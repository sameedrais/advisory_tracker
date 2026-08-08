const Sheet = require('../../models/Sheet');
const Team = require('../../models/Team');
const TeamSheet = require('../../models/TeamSheet');
const SheetResponseService = require('../SheetResponseService');
const { RESPONSE_WRITABLE_FIELDS } = require('../../validators/sheetResponseValidator');

class SheetDistributionService {
  static async distributeSheetToTeams(sheetId, teamIds, distributedBy) {
    const sheet = await Sheet.findById(sheetId);
    if (!sheet) {
      throw new Error('Sheet not found');
    }

    // Verify all teams exist
    for (const teamId of teamIds) {
      const team = await Team.findById(teamId);
      if (!team) {
        throw new Error(`Team with ID ${teamId} not found`);
      }
    }

    // Assign sheet to each team
    const assignments = [];
    for (const teamId of teamIds) {
      try {
        const assignment = await TeamSheet.assignSheetToTeam(sheetId, teamId, distributedBy);
        assignments.push(assignment);

        // Initialize this team's sheet_responses (with deployed_in_ke
        // auto-flagged 'Y' for products it owns, per team_products) right
        // away instead of waiting for a team member to open the sheet -
        // matched vulnerable products must show up on admin dashboards as
        // soon as the advisory is distributed, not only once someone starts
        // working on it.
        await SheetResponseService.initializeTeamSheetResponses(sheetId, [teamId], distributedBy);
      } catch (error) {
        // Continue if already assigned
        if (!error.message.includes('already assigned')) {
          throw error;
        }
      }
    }

    // Update sheet status to distributed
    await Sheet.update(sheetId, {
      status: 'distributed',
      distributed_at: new Date()
    });

    return assignments;
  }

  static async distributeToAllTeams(sheetId, distributedBy) {
    const activeTeams = await Team.findActiveTeams();
    const teamIds = activeTeams.map(team => team.id);

    return await this.distributeSheetToTeams(sheetId, teamIds, distributedBy);
  }

  static async getTeamSheets(teamId, status = null) {
    let assignments = await TeamSheet.getTeamSheetProgress(teamId);

    if (status) {
      assignments = assignments.filter(assignment => assignment.assignment_status === status);
    }

    return assignments;
  }

  static async startTeamSheet(sheetId, teamId, userId) {
    const assignment = await TeamSheet.findTeamAssignment(sheetId, teamId);
    if (!assignment) {
      throw new Error('Sheet not assigned to this team');
    }

    if (assignment.status !== 'assigned') {
      throw new Error('Sheet is not in assigned status');
    }

    return await TeamSheet.updateAssignmentStatus(sheetId, teamId, 'in_progress', userId);
  }

  static async submitTeamSheet(sheetId, teamId, responses, userId) {
    const assignment = await TeamSheet.findTeamAssignment(sheetId, teamId);
    if (!assignment) {
      throw new Error('Sheet not assigned to this team');
    }

    // Validate responses parameter
    if (!responses) {
      throw new Error('No responses provided');
    }

    // Convert responses to array format if it's an object
    let responsesArray = [];
    if (Array.isArray(responses)) {
      responsesArray = responses;
    } else if (typeof responses === 'object') {
      // Convert object format { "entryId": responseData } to array format
      responsesArray = Object.entries(responses).map(([entryId, responseData]) => ({
        original_entry_id: parseInt(entryId),
        ...responseData
      }));
    } else {
      throw new Error('Invalid responses format. Expected array or object.');
    }

    // Get team sheet ID for saving responses
    const db = require('../../config/db');
    const teamSheet = await db('team_sheets')
      .where({ sheet_id: sheetId, team_id: teamId })
      .first();

    if (!teamSheet) {
      throw new Error('Team sheet assignment not found');
    }

    // Save each individual response to sheet_responses table
    for (const response of responsesArray) {
      // Handle object format where entry ID is key and response is value
      let entryId, responseData;

      if (response && response.original_entry_id) {
        // Array format: [{ original_entry_id: 123, ...responseData }]
        entryId = response.original_entry_id;
        responseData = response;
      } else if (response && response.entryId) {
        // Alternative format: [{ entryId: 123, ...responseData }]
        entryId = response.entryId;
        responseData = response;
      } else {
        continue;
      }

      // Map frontend field names to database column names (using actual existing columns)
      const fieldMapping = {
        'current_status': 'current_status',
        'comments': 'comments',
        'risk_level': 'risk_level',
        'patching': 'comments', // Map patching info to comments since no dedicated field
        'patching_est_release_date': 'patching_est_release_date',
        'implementation_date': 'implementation_date',
        'vendor_contacted': 'vendor_contacted',
        'vendor_contact_date': 'vendor_contact_date',
        'compensatory_controls_provided': 'compensatory_controls_provided',
        'compensatory_controls_details': 'compensatory_controls_details',
        'estimated_time': 'estimated_time'
      };

      // Transform response data to match database schema
      const dbResponseData = {};
      Object.keys(responseData).forEach(key => {
        if (key === 'original_entry_id') {
          return; // Skip this as it's handled separately
        }

        const dbColumnName = fieldMapping[key] || key;

        if (RESPONSE_WRITABLE_FIELDS.includes(dbColumnName)) {
          // Convert empty strings to null for database compatibility
          let processedValue = responseData[key];
          if (processedValue === "" || processedValue === null || processedValue === undefined) {
            processedValue = null;
          }
          dbResponseData[dbColumnName] = processedValue;
        }
      });

      // Check if response already exists
      const existingResponse = await db('sheet_responses')
        .where({
          team_sheet_id: teamSheet.id,
          original_entry_id: entryId
        })
        .first();

      if (existingResponse) {
        // Update existing response
        await db('sheet_responses')
          .where('id', existingResponse.id)
          .update({
            ...dbResponseData,
            updated_by: userId,
            updated_at: db.fn.now()
          })
          .returning('*');
      } else {
        // Create new response
        const [newResponse] = await db('sheet_responses')
          .insert({
            team_sheet_id: teamSheet.id,
            original_entry_id: entryId,
            ...dbResponseData,
            updated_by: userId,
            created_at: db.fn.now(),
            updated_at: db.fn.now()
          })
          .returning('*');

        // Track the edit
        try {
          const EditedEntriesTrackingService = require('../EditedEntriesTrackingService');
          await EditedEntriesTrackingService.trackEntryEdit(userId, sheetId, entryId, newResponse.id);
        } catch (trackingError) {
          console.error('❌ Failed to track edit:', trackingError);
        }
      }
    }

    // Mark as completed and create notification
    await SheetResponseService.markTeamSheetCompleted(sheetId, teamId, userId);

    return { message: 'Sheet submitted successfully' };
  }
}

module.exports = SheetDistributionService;
