const db = require('../config/db');

class SheetResponse {
  static async findAll() {
    const result = await db.raw('SELECT * FROM sheet_responses ORDER BY created_at DESC');
    return result.rows;
  }

  static async findById(id) {
    const result = await db.raw('SELECT * FROM sheet_responses WHERE id = $1', [id]);
    return result.rows[0];
  }

  static async findByTeamSheetId(teamSheetId) {
    const result = await db('sheet_responses as sr')
      .join('sheet_entries as se', 'sr.original_entry_id', 'se.id')
      .select('sr.*', 'se.product_name as original_product_name', 'se.sites as original_sites')
      .where('sr.team_sheet_id', teamSheetId)
      .orderBy('sr.id');
    return result;
  }

  static async findByTeamSheetAndEntry(teamSheetId, originalEntryId) {
    const result = await db('sheet_responses')
      .where('team_sheet_id', teamSheetId)
      .where('original_entry_id', originalEntryId)
      .first();
    return result;
  }

  static async findByTeamSheet(sheetId, teamId) {
    const results = await db('sheet_responses as sr')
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
        'se.risk_level',
        'se.sites as original_sites',
        'ts.id as team_sheet_id'
      )
      .orderBy('sr.id');
    
    return results;
  }

  static async create(responseData) {
    const {
      team_sheet_id,
      original_entry_id,
      status,
      current_status,
      deployed_in_ke,
      vendor_contact_date,
      patching_est_release_date,
      implementation_date,
      estimated_completion_date,
      vendor_contacted,
      compensatory_controls_provided,
      compensatory_controls_details,
      estimated_time,
      comments,
      sites,
      updated_by
    } = responseData;

    const result = await db('sheet_responses')
      .insert({
        team_sheet_id,
        original_entry_id,
        status,
        current_status,
        deployed_in_ke,
        vendor_contact_date,
        patching_est_release_date,
        implementation_date,
        estimated_completion_date,
        vendor_contacted,
        compensatory_controls_provided,
        compensatory_controls_details,
        estimated_time,
        comments,
        sites: JSON.stringify(sites || []),
        updated_by,
        created_at: db.fn.now(),
        updated_at: db.fn.now()
      })
      .returning('*');

    return result[0];
  }

  static async update(id, responseData) {
    console.log('🔄 SheetResponse.update called with:', { id, responseData });
    
    // Filter out undefined values and the id field
    const updateData = {};
    Object.keys(responseData).forEach(key => {
      if (responseData[key] !== undefined && key !== 'id') {
        updateData[key] = responseData[key];
      }
    });

    // Always update the timestamp
    updateData.updated_at = db.fn.now();

    console.log('📝 Final update data for database:', updateData);

    try {
      // Use Knex query builder instead of raw SQL
      const result = await db('sheet_responses')
        .where('id', id)
        .update(updateData)
        .returning('*');

      console.log('✅ SheetResponse.update successful:', result[0]);
      return result[0];
    } catch (error) {
      console.error('❌ SheetResponse.update failed:', error);
      throw error;
    }
  }

  static async delete(id) {
    const result = await db.raw('DELETE FROM sheet_responses WHERE id = $1 RETURNING *', [id]);
    return result.rows[0];
  }

  // Initialize team responses when a sheet is assigned to a team
  static async initializeTeamResponses(teamSheetId, sheetId) {
    // Check if responses already exist
    const existingResponses = await this.findByTeamSheetId(teamSheetId);
    if (existingResponses.length > 0) {
      return existingResponses; // Already initialized
    }

    // Every team gets every entry in the sheet (full sheet), but if this
    // team actually owns the entry's product (team_products), that product
    // is confirmed installed/vulnerable for this team, so deployed_in_ke is
    // forced to 'Y' regardless of what the uploaded Excel said. Always the
    // same 'Y'/'N' values a team member's manual edit would send (see
    // TeamSheetEditor's Deployed in KE dropdown and team-responses.js), so
    // an auto-flagged entry and a manually-flagged one are indistinguishable
    // everywhere downstream (AllEntriesView, dashboard charts, etc.).
    const teamSheet = await db('team_sheets').where('id', teamSheetId).first();
    const teamId = teamSheet && teamSheet.team_id;

    const ownedProductIds = teamId
      ? new Set(
          (await db('team_products').where('team_id', teamId).select('product_id'))
            .map(row => row.product_id)
        )
      : new Set();

    // Get all original entries for this sheet
    const originalEntries = await db('sheet_entries')
      .where('sheet_id', sheetId)
      .orderBy('id');

    if (originalEntries.length === 0) {
      return [];
    }

    // Build all rows up front and insert in one batch instead of one INSERT
    // per entry - this now runs eagerly for every team the moment a sheet
    // is distributed (not lazily whenever a team member first opens it), so
    // a sheet with many entries/teams would otherwise serialize a lot of
    // round trips during the upload request itself.
    const now = new Date();
    const responseRows = originalEntries.map(entry => {
      const isOwnedByTeam = entry.product_id != null && ownedProductIds.has(entry.product_id);
      return {
        team_sheet_id: teamSheetId,
        original_entry_id: entry.id,
        status: entry.status || 'New',
        current_status: entry.current_status || 'New',
        deployed_in_ke: isOwnedByTeam ? 'Y' : (entry.deployed_in_ke || 'N'),
        vendor_contact_date: entry.vendor_contact_date,
        patching_est_release_date: entry.patching_est_release_date,
        implementation_date: entry.implementation_date,
        estimated_completion_date: entry.estimated_completion_date,
        vendor_contacted: entry.vendor_contacted || 'N',
        compensatory_controls_provided: entry.compensatory_controls_provided || 'N',
        compensatory_controls_details: entry.compensatory_controls_details,
        estimated_time: entry.estimated_time,
        comments: entry.comments,
        sites: JSON.stringify(entry.sites || []),
        updated_by: null, // Will be set when team member actually updates
        created_at: now,
        updated_at: now
      };
    });

    const responses = await db('sheet_responses').insert(responseRows).returning('*');

    return responses;
  }

  static async saveTeamResponse(sheetId, teamId, responses, userId) {
    try {
      // Get the team_sheet assignment
      const teamSheet = await db('team_sheets')
        .where({ sheet_id: sheetId, team_id: teamId })
        .first();
      
      if (!teamSheet) {
        throw new Error('Team sheet assignment not found');
      }

      // Save the responses as a JSON blob (simple implementation)
      const responseData = {
        team_sheet_id: teamSheet.id,
        response_data: JSON.stringify(responses),
        submitted_by: userId,
        submitted_at: new Date(),
        created_at: new Date(),
        updated_at: new Date()
      };

      // Insert or update the response
      const existingResponse = await db('team_sheet_responses')
        .where('team_sheet_id', teamSheet.id)
        .first();

      if (existingResponse) {
        // Update existing response
        await db('team_sheet_responses')
          .where('team_sheet_id', teamSheet.id)
          .update({
            response_data: responseData.response_data,
            submitted_by: userId,
            submitted_at: new Date(),
            updated_at: new Date()
          });
      } else {
        // Create new response
        await db('team_sheet_responses').insert(responseData);
      }

      return { success: true, message: 'Team response saved successfully' };
    } catch (error) {
      console.error('Error saving team response:', error);
      throw error;
    }
  }

  static async getSheetResponsesSummary(sheetId) {
    try {
      const result = await db('team_sheets as ts')
        .join('teams as t', 'ts.team_id', 't.id')
        .leftJoin('team_sheet_responses as tsr', 'ts.id', 'tsr.team_sheet_id')
        .select(
          't.name as team_name',
          't.id as team_id',
          'ts.status as team_status',
          'ts.assigned_at',
          'ts.completed_at',
          'tsr.response_data',
          'tsr.submitted_at',
          'tsr.submitted_by'
        )
        .where('ts.sheet_id', sheetId)
        .orderBy('t.name');
      
      return result;
    } catch (error) {
      console.error('Error getting sheet responses summary:', error);
      throw error;
    }
  }
}

module.exports = SheetResponse;
