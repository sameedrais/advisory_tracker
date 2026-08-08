const Sheet = require('../../models/Sheet');
const SheetResponse = require('../../models/SheetResponse');
const FileProcessingService = require('../FileProcessingService');

class SheetCrudService {
  static async getAllSheets() {
    return await Sheet.findAll();
  }

  static async getSheetById(id) {
    const sheet = await Sheet.findById(id);
    if (!sheet) {
      throw new Error('Sheet not found');
    }
    return sheet;
  }

  static async getSheetWithAssignments(id) {
    const assignments = await Sheet.findWithAssignments(id);
    if (!assignments || assignments.length === 0) {
      throw new Error('Sheet not found');
    }
    return assignments;
  }

  static async createMonthlySheet(sheetData, createdBy, fileInfo = null) {
    const { title, description, month_year } = sheetData;

    // Validate month_year format (YYYY-MM-DD or YYYY-MM)
    const monthYearDate = new Date(month_year);
    if (isNaN(monthYearDate.getTime())) {
      throw new Error('Invalid month_year format. Use YYYY-MM-DD or YYYY-MM');
    }

    // Check if sheet for this month already exists
    const existingSheets = await Sheet.getAll(1, 100, {
      month_year: month_year.length === 7 ? `${month_year}-01` : month_year
    });

    if (existingSheets.data.length > 0) {
      throw new Error(`Sheet for ${month_year} already exists`);
    }

    let processedFileData = null;
    let templateFields = [];

    // Process uploaded file if provided
    if (fileInfo) {
      try {
        processedFileData = await FileProcessingService.processSheetFile(
          fileInfo.path,
          fileInfo.extension
        );

        // Validate file structure
        const validation = FileProcessingService.validateSheetStructure(processedFileData);
        if (!validation.isValid) {
          throw new Error(`File validation failed: ${validation.errors.join(', ')}`);
        }

        templateFields = processedFileData.templateFields;
      } catch (error) {
        throw new Error(`File processing failed: ${error.message}`);
      }
    } else {
      // Use default template fields if no file uploaded
      templateFields = [
        { name: 'product_name', label: 'Product Name', type: 'text', required: true },
        { name: 'location', label: 'Location', type: 'text', required: true },
        { name: 'deployed_in_ke', label: 'Deployed in KE?', type: 'select', options: ['Yes', 'No'], required: true },
        { name: 'installation_date', label: 'Installation Date', type: 'date', required: false },
        { name: 'status', label: 'Status', type: 'select', options: ['Active', 'Inactive', 'Pending'], required: true },
        { name: 'cost', label: 'Cost', type: 'number', required: false },
        { name: 'vendor', label: 'Vendor', type: 'text', required: false },
        { name: 'notes', label: 'Notes', type: 'textarea', required: false }
      ];
    }

    const sheetRecord = await Sheet.create({
      title,
      description,
      file_name: fileInfo ? fileInfo.originalName : null,
      file_path: fileInfo ? fileInfo.path : null,
      month_year: month_year.length === 7 ? `${month_year}-01` : month_year,
      uploaded_by: createdBy,
      status: 'draft'
    });

    // Save individual entries to database if file was processed
    let savedEntries = null;
    if (processedFileData && processedFileData.rows.length > 0) {
      try {
        const SheetEntryService = require('../SheetEntryService');
        savedEntries = await SheetEntryService.saveSheetEntries(sheetRecord.id, processedFileData);
        console.log(`✅ Saved ${savedEntries.count} entries to database for sheet ${sheetRecord.id}`);

        // Verify entries were actually saved
        const db = require('../../config/db');
        const actualEntryCount = await db('sheet_entries')
          .where('sheet_id', sheetRecord.id)
          .count('* as count');

        if (Number(actualEntryCount[0].count) === 0) {
          // Previously this only logged a warning and let the sheet stand
          // as if the upload had succeeded (e.g. one bad row - a CVE list
          // over the old varchar(2000) cap - failed the entire batch
          // INSERT). The sheet then still got auto-distributed to every
          // team below, so every team saw an empty sheet with zero rows
          // and no error anywhere. Treat this as a hard failure instead.
          throw new Error('No entries were saved to the database for this file - the upload cannot be completed.');
        }
        console.log(`✅ Verified ${actualEntryCount[0].count} entries in database for sheet ${sheetRecord.id}`);
      } catch (entryError) {
        console.error('Error saving entries to database:', entryError.message);
        console.error('Entry error details:', entryError.stack);
        // Roll back the sheet record created above - leaving it in place
        // would still trigger auto-distribution below against zero entries.
        const db = require('../../config/db');
        await db('sheets').where('id', sheetRecord.id).del();
        throw new Error(`Failed to save sheet entries: ${entryError.message}`);
      }
    } else {
      console.log('ℹ️  No file data to process or no rows found in uploaded file');
    }

    // Automatically distribute to all active teams
    try {
      const SheetDistributionService = require('./SheetDistributionService');
      const assignments = await SheetDistributionService.distributeToAllTeams(sheetRecord.id, createdBy);
      console.log(`✅ Sheet ${sheetRecord.id} automatically distributed to all teams:`, assignments.length);
    } catch (distributionError) {
      console.error('Error auto-distributing sheet to teams:', distributionError.message);
      // Don't fail the creation if distribution fails
    }

    return {
      sheet: sheetRecord,
      fileData: processedFileData,
      templateFields: templateFields,
      savedEntries: savedEntries
    };
  }

  static async updateSheet(id, sheetData) {
    const existingSheet = await Sheet.findById(id);
    if (!existingSheet) {
      throw new Error('Sheet not found');
    }

    // Don't allow updating if sheet is already distributed
    if (existingSheet.status === 'distributed') {
      throw new Error('Cannot update sheet that has been distributed');
    }

    if (sheetData.template_fields) {
      sheetData.template_fields = JSON.stringify(sheetData.template_fields);
    }

    return await Sheet.update(id, sheetData);
  }

  static async getSheetResponses(sheetId) {
    const sheet = await Sheet.findById(sheetId);
    if (!sheet) {
      throw new Error('Sheet not found');
    }

    return await SheetResponse.getSheetResponsesSummary(sheetId);
  }

  static async getCurrentMonthSheets() {
    return await Sheet.getCurrentMonthSheets();
  }

  static async getSheetsByStatus(status) {
    return await Sheet.getSheetsByStatus(status);
  }

  static async deleteSheet(id) {
    const db = require('../../config/db');

    // Use a transaction to ensure all deletions succeed or fail together
    return await db.transaction(async (trx) => {
      const existingSheet = await Sheet.findById(id);
      if (!existingSheet) {
        throw new Error('Sheet not found');
      }

      // Check if sheet has been distributed to teams
      const teamSheets = await trx('team_sheets').where('sheet_id', id);
      if (teamSheets.length > 0) {
        console.log(`Sheet ${id} has been distributed to ${teamSheets.length} teams, cleaning up...`);

        // Delete all sheet responses first (cascade should handle this, but explicit cleanup)
        const teamSheetIds = teamSheets.map(ts => ts.id);
        const deletedResponses = await trx('sheet_responses').whereIn('team_sheet_id', teamSheetIds).del();
        console.log(`Deleted ${deletedResponses} sheet responses`);

        // Delete team sheet assignments
        const deletedTeamSheets = await trx('team_sheets').where('sheet_id', id).del();
        console.log(`Deleted ${deletedTeamSheets} team sheet assignments`);
      }

      // Delete all sheet entries associated with this sheet
      const deletedEntries = await trx('sheet_entries').where('sheet_id', id).del();
      console.log(`Deleted ${deletedEntries} sheet entries for sheet ${id}`);

      // Finally delete the main sheet record
      const deletedCount = await trx('sheets').where('id', id).del();

      if (deletedCount === 0) {
        throw new Error('Sheet could not be deleted');
      }

      console.log(`Successfully deleted sheet ${id} and all related records`);
      return {
        success: true,
        deletedSheet: true,
        deletedEntries,
        deletedTeamSheets: teamSheets.length
      };
    });
  }

  static async getTeamSheetDetails(sheetId, teamId) {
    const sheet = await Sheet.findByTeamAndMonth(teamId, null, null); // Will need to adjust this
    if (!sheet) {
      throw new Error('Sheet not found for this team');
    }

    const responses = await SheetResponse.findByTeamSheet(sheetId, teamId);

    return {
      sheet,
      responses
    };
  }

  static async getAllSheetsWithFilters(page = 1, limit = 10, filters = {}) {
    try {
      return await Sheet.getAll(page, limit, filters);
    } catch (error) {
      throw new Error(`Failed to get sheets: ${error.message}`);
    }
  }

  static async getMonthlySheetSummary(year, month) {
    try {
      const sheets = await Sheet.getAll(1, 100, { year, month });

      const summary = {
        total_sheets: sheets.data.length,
        completed_sheets: sheets.data.filter(s => s.status === 'completed').length,
        in_progress_sheets: sheets.data.filter(s => s.status === 'in_progress').length,
        distributed_sheets: sheets.data.filter(s => s.status === 'distributed').length
      };

      return {
        year,
        month,
        sheets: sheets.data,
        summary
      };
    } catch (error) {
      throw new Error(`Failed to get monthly summary: ${error.message}`);
    }
  }
}

module.exports = SheetCrudService;
