const Sheet = require('../../models/Sheet');
const SheetResponse = require('../../models/SheetResponse');
const TeamSheet = require('../../models/TeamSheet');
const SheetResponseService = require('../SheetResponseService');
const SheetCrudService = require('./SheetCrudService');

class SheetViewService {
  // Get filtered sheet responses for admin analysis
  static async getFilteredSheetData(sheetId, filters = {}) {
    try {
      const sheet = await Sheet.findById(sheetId);
      if (!sheet) {
        throw new Error('Sheet not found');
      }

      const responses = await Sheet.getSheetResponsesWithFilters(sheetId, filters);

      // Add summary statistics
      const summary = {
        total_responses: responses.length,
        teams_responded: [...new Set(responses.map(r => r.team_name))].length,
        deployed_in_ke_yes: responses.filter(r =>
          r.response_data && r.response_data.deployed_in_ke === 'Yes'
        ).length,
        deployed_in_ke_no: responses.filter(r =>
          r.response_data && r.response_data.deployed_in_ke === 'No'
        ).length
      };

      return {
        sheet,
        responses,
        summary,
        filters_applied: filters
      };
    } catch (error) {
      throw new Error(`Failed to get filtered sheet data: ${error.message}`);
    }
  }

  // Get sheet with team-specific versions (Admin only)
  static async getSheetByTeams(sheetId) {
    try {
      const sheet = await SheetCrudService.getSheetById(sheetId);

      // Get all teams that have this sheet assigned
      const db = require('../../config/db');
      const teamAssignments = await db('team_sheets')
        .join('teams', 'team_sheets.team_id', 'teams.id')
        .where('team_sheets.sheet_id', sheetId)
        .select(
          'teams.id as team_id',
          'teams.name as team_name',
          'team_sheets.status',
          'team_sheets.assigned_at',
          'team_sheets.completed_at'
        );

      // Get responses for each team
      const teamViews = await Promise.all(
        teamAssignments.map(async (assignment) => {
          const responses = await SheetResponseService.getTeamDetailedResponses(sheetId, assignment.team_id);

          return {
            team_id: assignment.team_id,
            team_name: assignment.team_name,
            assignment_status: assignment.status,
            assigned_at: assignment.assigned_at,
            completed_at: assignment.completed_at,
            responses: responses,
            response_count: responses.length
          };
        })
      );

      return {
        sheet: sheet,
        team_versions: teamViews,
        total_teams: teamViews.length
      };
    } catch (error) {
      console.error('❌ Error in getSheetByTeams:', error);
      throw error;
    }
  }

  // Get specific team's version of a sheet (Admin only)
  static async getSheetForTeam(sheetId, teamId) {
    // Verify sheet exists
    const sheet = await SheetCrudService.getSheetById(sheetId);

    // Verify team assignment
    const db = require('../../config/db');
    const assignment = await db('team_sheets')
      .join('teams', 'team_sheets.team_id', 'teams.id')
      .where({
        'team_sheets.sheet_id': sheetId,
        'team_sheets.team_id': teamId
      })
      .select(
        'teams.id as team_id',
        'teams.name as team_name',
        'team_sheets.status',
        'team_sheets.assigned_at',
        'team_sheets.completed_at'
      )
      .first();

    if (!assignment) {
      throw new Error('Team not assigned to this sheet');
    }

    // Get team's responses
    const responses = await SheetResponse.findByTeamSheet(sheetId, teamId);

    // Process response data from JSONB format
    let responseMap = {};
    let responseCount = 0;

    if (responses.length > 0) {
      const response = responses[0]; // Should be only one response per team
      if (response.response_data) {
        responseMap = response.response_data;
        responseCount = Object.keys(response.response_data).length;
      }
    }

    return {
      sheet: sheet,
      team: {
        team_id: assignment.team_id,
        team_name: assignment.team_name,
        assignment_status: assignment.status,
        assigned_at: assignment.assigned_at,
        completed_at: assignment.completed_at
      },
      responses: responseMap,
      response_count: responseCount
    };
  }

  // Get all sheets with team-specific status summary (Admin only)
  static async getAllSheetsWithTeamStatus() {
    const db = require('../../config/db');

    // Get all sheets with basic info
    const sheets = await Sheet.findAll();

    // For each sheet, get team assignment summary
    const sheetsWithTeamStatus = await Promise.all(
      sheets.map(async (sheet) => {
        // Get team assignments for this sheet
        const teamAssignments = await db('team_sheets')
          .join('teams', 'team_sheets.team_id', 'teams.id')
          .where('team_sheets.sheet_id', sheet.id)
          .select(
            'teams.id as team_id',
            'teams.name as team_name',
            'team_sheets.status',
            'team_sheets.assigned_at',
            'team_sheets.completed_at'
          );

        // Get response counts for each team
        const teamSummary = await Promise.all(
          teamAssignments.map(async (assignment) => {
            const responseCount = await db('sheet_responses')
              .join('team_sheets', 'sheet_responses.team_sheet_id', 'team_sheets.id')
              .where({
                'team_sheets.sheet_id': sheet.id,
                'team_sheets.team_id': assignment.team_id
              })
              .count('* as count')
              .first();

            return {
              team_id: assignment.team_id,
              team_name: assignment.team_name,
              status: assignment.status,
              assigned_at: assignment.assigned_at,
              completed_at: assignment.completed_at,
              response_count: parseInt(responseCount.count),
              has_responses: parseInt(responseCount.count) > 0
            };
          })
        );

        return {
          ...sheet,
          teams: teamSummary,
          total_teams_assigned: teamSummary.length,
          teams_with_responses: teamSummary.filter(t => t.has_responses).length,
          teams_completed: teamSummary.filter(t => t.status === 'completed').length
        };
      })
    );

    return sheetsWithTeamStatus;
  }

  static async getTeamSheetData(sheetId, teamId, showOnlyEdited = false) {
    const sheet = await Sheet.findById(sheetId);
    if (!sheet) {
      throw new Error('Sheet not found');
    }

    // Get team assignment details
    const assignment = await TeamSheet.findTeamAssignment(sheetId, teamId);
    if (!assignment) {
      throw new Error('Team not assigned to this sheet');
    }

    const db = require('../../config/db');

    // Get team information for reference
    const team = await db('teams').where('id', teamId).first();
    if (!team) {
      throw new Error('Team not found');
    }

    // Every team gets the full sheet - every entry, regardless of whether
    // the product is in this team's team_products inventory. team_products
    // is used only to auto-flag deployed_in_ke = 'Yes' on this team's
    // response for products it actually owns (see
    // SheetResponse.initializeTeamResponses), not to hide rows.
    const teamEntries = await db('sheet_entries')
      .where('sheet_entries.sheet_id', sheetId)
      .select('sheet_entries.*')
      .orderBy('sheet_entries.id');

    // Get all original entries for this sheet (unfiltered - used only to
    // seed sheet_responses rows below, must never be product-filtered so
    // status tracking still works for every entry regardless of visibility)
    const originalEntries = await db('sheet_entries')
      .where('sheet_id', sheetId)
      .select('*')
      .orderBy('id');

    // Get team-specific responses from sheet_responses table
    let teamResponses = [];
    try {
      // Try to get responses using the original_entry_id join
      teamResponses = await db('sheet_responses as sr')
        .join('sheet_entries as se', 'sr.original_entry_id', 'se.id')
        .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
        .where('ts.sheet_id', sheetId)
        .where('ts.team_id', teamId)
        .select(
          'sr.*',
          'se.product_name',
          'se.oem_vendor as vendor_name',
          'se.cve',
          'se.source',
          'se.risk_level as original_risk_level',
          'se.sites as original_sites'
        )
        .orderBy('sr.id');
    } catch (error) {
      console.log('⚠️ original_entry_id column not found, trying alternative approach');
      // Fallback: get responses without joining sheet_entries
      teamResponses = await db('sheet_responses as sr')
        .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
        .where('ts.sheet_id', sheetId)
        .where('ts.team_id', teamId)
        .select('sr.*')
        .orderBy('sr.id');
    }

    // If no team responses exist yet, initialize them
    if (teamResponses.length === 0 && originalEntries.length > 0) {
      console.log(`Initializing team responses for team ${team.name} (ID: ${teamId}) in sheet ${sheetId}`);
      try {
        await SheetResponseService.initializeTeamSheetResponses(sheetId, [teamId], assignment.assigned_by);

        // Fetch the newly created responses
        try {
          const newResponses = await db('sheet_responses as sr')
            .join('sheet_entries as se', 'sr.original_entry_id', 'se.id')
            .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
            .where('ts.sheet_id', sheetId)
            .where('ts.team_id', teamId)
            .select(
              'sr.*',
              'se.product_name',
              'se.oem_vendor as vendor_name',
              'se.cve',
              'se.source',
              'se.risk_level as original_risk_level',
              'se.sites as original_sites'
            )
            .orderBy('sr.id');

          teamResponses = newResponses;
        } catch (error) {
          console.log('⚠️ Could not fetch new responses with join, using fallback');
          const newResponses = await db('sheet_responses as sr')
            .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
            .where('ts.sheet_id', sheetId)
            .where('ts.team_id', teamId)
            .select('sr.*')
            .orderBy('sr.id');

          teamResponses = newResponses;
        }
      } catch (initError) {
        console.error('Failed to initialize team responses:', initError);
        // Continue with empty responses
      }
    }

    // Filter entries based on showOnlyEdited parameter
    let filteredEntries = teamEntries;
    if (showOnlyEdited) {
      try {
        // Use the tracking service to get edited entry IDs
        const EditedEntriesTrackingService = require('../EditedEntriesTrackingService');
        await EditedEntriesTrackingService.ensureTableExists();

        const editedEntryIds = await EditedEntriesTrackingService.getTeamEditedEntryIds(teamId, sheetId);

        if (editedEntryIds.length > 0) {
          // Filter to show only entries that this team has edited
          filteredEntries = teamEntries.filter(entry =>
            editedEntryIds.includes(entry.id)
          );
        } else {
          // Fallback to the old method if no tracking data exists
          // Get responses for entries assigned to this team to find edited entries
          const teamResponsesForFiltering = await db('sheet_responses as sr')
            .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
            .where('ts.sheet_id', sheetId)
            .where('ts.team_id', teamId)
            .whereIn('sr.original_entry_id', teamEntries.map(e => e.id))
            .select('sr.*')
            .orderBy('sr.id');

          const editedEntryIdsFallback = teamResponsesForFiltering
            .filter(response => {
              // Consider an entry as edited if it has any non-null, non-empty values
              return response.current_status ||
                     response.comments ||
                     response.vendor_contacted ||
                     response.compensatory_controls_provided ||
                     response.estimated_time ||
                     (Array.isArray(response.sites) && response.sites.length > 0) ||
                     response.vendor_contact_date ||
                     response.patching_est_release_date ||
                     response.implementation_date ||
                     response.compensatory_controls_details;
            })
            .map(response => response.original_entry_id);

          // Filter to show only entries that this team has edited
          filteredEntries = teamEntries.filter(entry =>
            editedEntryIdsFallback.includes(entry.id)
          );
        }
      } catch (error) {
        console.error('Error filtering edited entries:', error);
        // Fallback to showing all entries if filtering fails
        filteredEntries = teamEntries;
      }
    }

    // Get responses for filtered entries
    const responsesForFilteredEntries = await db('sheet_responses as sr')
      .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
      .where('ts.sheet_id', sheetId)
      .where('ts.team_id', teamId)
      .whereIn('sr.original_entry_id', filteredEntries.map(e => e.id))
      .select('sr.*')
      .orderBy('sr.id');

    // Merge response data into entries for better data access
    const entriesWithResponses = filteredEntries.map(entry => {
      const response = responsesForFilteredEntries.find(r => r.original_entry_id === entry.id);
      if (response) {
        return {
          ...entry,
          // Add original_entry_id for frontend compatibility
          original_entry_id: entry.id,
          // Override entry data with response data where available
          status: response.status || entry.status,
          current_status: response.current_status || entry.current_status,
          comments: response.comments || entry.comments,
          deployed_in_ke: response.deployed_in_ke || entry.deployed_in_ke,
          vendor_contacted: response.vendor_contacted || entry.vendor_contacted,
          vendor_contact_date: response.vendor_contact_date || entry.vendor_contact_date,
          compensatory_controls_provided: response.compensatory_controls_provided || entry.compensatory_controls_provided,
          compensatory_controls_details: response.compensatory_controls_details || entry.compensatory_controls_details,
          estimated_time: response.estimated_time || entry.estimated_time,
          sites: (Array.isArray(response.sites) && response.sites.length > 0) ? response.sites : (entry.sites || []),
          patching_est_release_date: response.patching_est_release_date || entry.patching_est_release_date,
          implementation_date: response.implementation_date || entry.implementation_date,
          updated_by: response.updated_by,
          updated_at: response.updated_at,
          response_id: response.id
        };
      }
      return {
        ...entry,
        // Add original_entry_id for frontend compatibility even when no response exists
        original_entry_id: entry.id
      };
    });

    return {
      sheet,
      assignment: {
        ...assignment,
        team_id: teamId,
        team_name: team.name,
        status: assignment.status || 'assigned',
        assigned_at: assignment.assigned_at,
        completed_at: assignment.completed_at
      },
      assignment_status: assignment.status || 'assigned',
      team_id: teamId,
      team_name: team.name,
      assigned_at: assignment.assigned_at,
      submitted_at: assignment.completed_at,
      entries: entriesWithResponses,
      responses: teamResponses,
      response_count: teamResponses.length,
      entry_count: filteredEntries.length,
      completion_percentage: assignment.completion_percentage || 0,
      data_source: 'team_responses',
      display_mode: showOnlyEdited ? 'edited_only' : 'team_specific'
    };
  }

  // Enhanced method for admin live viewing of all team responses
  static async getAdminLiveView(sheetId) {
    const sheet = await Sheet.findById(sheetId);
    if (!sheet) {
      throw new Error('Sheet not found');
    }

    const db = require('../../config/db');

    // Get all teams assigned to this sheet
    const teamAssignments = await db('team_sheets')
      .join('teams', 'team_sheets.team_id', 'teams.id')
      .where('team_sheets.sheet_id', sheetId)
      .select(
        'teams.id as team_id',
        'teams.name as team_name',
        'team_sheets.status as assignment_status',
        'team_sheets.assigned_at',
        'team_sheets.completed_at'
      );

    // Get all original entries for this sheet
    const allEntries = await db('sheet_entries')
      .where('sheet_id', sheetId)
      .select('*')
      .orderBy('id');

    // Get all team responses for this sheet
    const allTeamResponses = await db('sheet_responses as sr')
      .join('sheet_entries as se', 'sr.original_entry_id', 'se.id')
      .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
      .join('teams as t', 'ts.team_id', 't.id')
      .where('ts.sheet_id', sheetId)
      .select(
        'sr.*',
        'se.product_name',
        'se.oem_vendor as vendor_name',
        'se.cve',
        'se.source',
        'se.risk_level as original_risk_level',
        'se.sites as original_sites',
        't.name as team_name',
        't.id as team_id'
      )
      .orderBy('t.name', 'se.id');

    // Organize data by team
    const teamViews = teamAssignments.map(assignment => {
      const teamEntries = allEntries.filter(entry =>
        entry.assigned_team === assignment.team_name ||
        entry.assigned_team === assignment.team_id.toString() ||
        entry.team === assignment.team_name ||
        entry.team === assignment.team_id.toString()
      );

      const teamResponses = allTeamResponses.filter(response =>
        response.team_id === assignment.team_id
      );

      // Calculate completion statistics
      const totalEntries = teamEntries.length;
      const completedEntries = teamEntries.filter(entry =>
        entry.current_status === 'Completed' || entry.is_completed
      ).length;
      const inProgressEntries = teamEntries.filter(entry =>
        entry.current_status === 'In Progress'
      ).length;
      const pendingEntries = teamEntries.filter(entry =>
        entry.current_status === 'Pending'
      ).length;

      return {
        team_id: assignment.team_id,
        team_name: assignment.team_name,
        assignment_status: assignment.assignment_status,
        assigned_at: assignment.assigned_at,
        completed_at: assignment.completed_at,
        entries: teamEntries,
        submitted_responses: teamResponses,
        statistics: {
          total_entries: totalEntries,
          completed_entries: completedEntries,
          in_progress_entries: inProgressEntries,
          pending_entries: pendingEntries
        },
        last_updated: teamEntries.length > 0 ?
          Math.max(...teamEntries.map(e => new Date(e.updated_at || e.created_at).getTime())) : null
      };
    });

    // Overall sheet statistics
    const totalEntries = allEntries.length;
    const totalCompleted = allEntries.filter(entry =>
      entry.current_status === 'Completed' || entry.is_completed
    ).length;
    const totalInProgress = allEntries.filter(entry =>
      entry.current_status === 'In Progress'
    ).length;

    return {
      sheet: {
        ...sheet,
        total_entries: totalEntries,
        total_completed: totalCompleted,
        total_in_progress: totalInProgress
      },
      team_views: teamViews,
      all_entries: allEntries,
      last_activity: allEntries.length > 0 ?
        Math.max(...allEntries.map(e => new Date(e.updated_at || e.created_at).getTime())) : null,
      view_mode: 'admin_live_view'
    };
  }

  // Get real-time updates for a specific team
  static async getTeamLiveUpdates(sheetId, teamId, lastUpdateTime = null) {
    try {
      const db = require('../../config/db');

      // Get team responses that have been updated since lastUpdateTime
      let query = db('sheet_responses as sr')
        .join('sheet_entries as se', 'sr.original_entry_id', 'se.id')
        .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
        .join('teams as t', 'ts.team_id', 't.id')
        .where('ts.sheet_id', sheetId)
        .where('t.id', teamId)
        .select(
          'sr.*',
          'se.product_name',
          'se.oem_vendor as vendor_name',
          'se.cve',
          'se.source',
          'se.risk_level as original_risk_level',
          'se.sites as original_sites',
          't.name as team_name',
          't.id as team_id'
        )
        .orderBy('sr.updated_at', 'desc');

      // If lastUpdateTime is provided, only get updates since then
      if (lastUpdateTime) {
        query = query.where('sr.updated_at', '>', new Date(lastUpdateTime));
      }

      const updates = await query;

      // Get team sheet status updates
      const teamSheetUpdates = await db('team_sheets as ts')
        .join('teams as t', 'ts.team_id', 't.id')
        .where('ts.sheet_id', sheetId)
        .where('t.id', teamId)
        .select('ts.*', 't.name as team_name')
        .first();

      return {
        updates: updates,
        team_sheet_status: teamSheetUpdates,
        last_update_time: new Date().toISOString(),
        update_count: updates.length
      };
    } catch (error) {
      console.error('Error getting team live updates:', error);
      throw error;
    }
  }

  // Get summary of all teams' progress for admin dashboard
  static async getSheetProgressSummary(sheetId) {
    const db = require('../../config/db');

    const sheet = await Sheet.findById(sheetId);
    if (!sheet) {
      throw new Error('Sheet not found');
    }

    // Get all entries for this sheet
    const allEntries = await db('sheet_entries')
      .where('sheet_id', sheetId)
      .select('*');

    // Get team assignments
    const teamAssignments = await db('team_sheets')
      .join('teams', 'team_sheets.team_id', 'teams.id')
      .where('team_sheets.sheet_id', sheetId)
      .select(
        'teams.id as team_id',
        'teams.name as team_name',
        'team_sheets.status as assignment_status'
      );

    // Calculate progress for each team
    const teamProgress = teamAssignments.map(assignment => {
      const teamEntries = allEntries.filter(entry =>
        entry.assigned_team === assignment.team_name ||
        entry.assigned_team === assignment.team_id.toString() ||
        entry.team === assignment.team_name ||
        entry.team === assignment.team_id.toString()
      );

      const completed = teamEntries.filter(entry =>
        entry.current_status === 'Completed' || entry.is_completed
      ).length;
      const inProgress = teamEntries.filter(entry =>
        entry.current_status === 'In Progress'
      ).length;
      const pending = teamEntries.filter(entry =>
        entry.current_status === 'Pending'
      ).length;

      return {
        team_id: assignment.team_id,
        team_name: assignment.team_name,
        assignment_status: assignment.assignment_status,
        total_entries: teamEntries.length,
        completed_entries: completed,
        in_progress_entries: inProgress,
        pending_entries: pending
      };
    });

    // Overall statistics
    const totalEntries = allEntries.length;
    const totalCompleted = allEntries.filter(entry =>
      entry.current_status === 'Completed' || entry.is_completed
    ).length;

    return {
      sheet_id: sheetId,
      sheet_title: sheet.title,
      total_entries: totalEntries,
      total_completed: totalCompleted,
      overall_completion_percentage: totalEntries > 0 ? Math.round((totalCompleted / totalEntries) * 100) : 0,
      team_progress: teamProgress,
      last_updated: allEntries.length > 0 ?
        Math.max(...allEntries.map(e => new Date(e.updated_at || e.created_at).getTime())) : null
    };
  }
}

module.exports = SheetViewService;
