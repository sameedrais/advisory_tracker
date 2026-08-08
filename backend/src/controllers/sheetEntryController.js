const path = require('path');
const db = require('../config/db');
const SheetEntryService = require('../services/SheetEntryService');
const SheetService = require('../services/SheetService');
const { scopeEntriesToTeam, userOwnsSheet } = require('../middlewares/teamScope');
const { broadcastToAdmins } = require('../routes/sse');

const sheetEntryController = {
  async uploadSheet(req, res) {
    try {
      if (req.user.role !== 'admin') {
        return res.status(403).json({
          message: 'Access denied. Only administrators can upload sheets.'
        });
      }

      if (!req.file) {
        return res.status(400).json({ message: 'No file uploaded' });
      }

      const { month, year } = req.body;
      const monthYear = month && year ? `${year}-${month.padStart(2, '0')}` : new Date().toISOString().slice(0, 7);

      const sheetData = {
        title: `Monthly Advisory Report - ${monthYear}`,
        description: `Uploaded sheet for ${monthYear}`,
        month_year: `${monthYear}-01`
      };

      const sheetResult = await SheetService.createMonthlySheet(sheetData, req.user.id, {
        originalName: req.file.originalname,
        path: req.file.path,
        extension: path.extname(req.file.originalname).toLowerCase()
      });

      const sheetId = sheetResult.sheet.id;
      console.log('File processed successfully:', {
        sheetId,
        totalRows: sheetResult.fileData ? sheetResult.fileData.totalRows : 0,
        templateFields: sheetResult.templateFields ? sheetResult.templateFields.length : 0
      });

      // Sheet is automatically distributed to all teams in SheetService.uploadFileToSheet
      res.json({
        message: 'File uploaded and distributed to all teams successfully',
        sheet: sheetResult.sheet,
        processedCount: sheetResult.fileData ? sheetResult.fileData.totalRows : 0,
        totalRows: sheetResult.fileData ? sheetResult.fileData.totalRows : 0,
        headers: sheetResult.fileData ? sheetResult.fileData.headers : []
      });
    } catch (error) {
      console.error('Error uploading file:', error);

      // A bad file or a duplicate month is a client error, not a server
      // fault - classify instead of blindly returning 500 with a raw stack.
      const message = error.message || '';
      const isValidationError =
        message.includes('File processing failed') ||
        message.includes('File validation failed') ||
        message.includes('Failed to save sheet entries');
      const isConflict = message.includes('already exists');

      if (isConflict) {
        return res.status(409).json({ message: 'A sheet for this month already exists', error: message });
      }
      if (isValidationError) {
        return res.status(400).json({ message: 'The uploaded file could not be processed', error: message });
      }
      res.status(500).json({ message: 'Failed to upload and process file' });
    }
  },

  async getAllEntries(req, res) {
    try {
      const entries = await SheetEntryService.getAllEntries();
      res.json(scopeEntriesToTeam(entries, req.user));
    } catch (error) {
      console.error('Error getting all entries:', error);
      res.status(500).json({ message: 'Failed to retrieve entries', error: error.message });
    }
  },

  async filterEntriesPost(req, res) {
    try {
      const filters = req.body.filters || {};
      const allEntries = await SheetEntryService.filterEntries(filters);
      const entries = scopeEntriesToTeam(allEntries, req.user);

      res.json({
        message: 'Entries filtered successfully',
        data: entries,
        count: entries.length
      });
    } catch (error) {
      console.error('Error filtering entries:', error);
      res.status(500).json({ message: 'Failed to filter entries', error: error.message });
    }
  },

  async getStats(req, res) {
    try {
      const stats = await SheetEntryService.getEntryStats();
      res.json(stats);
    } catch (error) {
      console.error('Error getting entry statistics:', error);
      res.status(500).json({ message: 'Failed to retrieve statistics', error: error.message });
    }
  },

  async filterEntriesGet(req, res) {
    try {
      const filters = SheetEntryService.buildFiltersFromQuery(req.query);
      const allEntries = await SheetEntryService.filterEntries(filters);
      const entries = scopeEntriesToTeam(allEntries, req.user);

      res.json(entries);
    } catch (error) {
      console.error('Error filtering entries:', error);
      res.status(500).json({ message: 'Failed to filter entries', error: error.message });
    }
  },

  // Team-isolation is enforced by the requireTeamSheetAccess middleware
  // bound to this route (see routes/sheetEntries.js) - without it, any
  // authenticated user could read another team's entries for a sheet just
  // by knowing/guessing its sheetId (IDOR/BOLA).
  async getEntriesForSheet(req, res) {
    try {
      const entries = await SheetEntryService.filterEntries({ sheet_id: req.params.sheetId });
      res.json(entries);
    } catch (error) {
      console.error('Error getting entries for sheet:', error);
      res.status(500).json({ message: 'Failed to retrieve entries for sheet', error: error.message });
    }
  },

  async updateEntry(req, res) {
    try {
      const { id } = req.params;
      const updateData = req.body;

      let existingEntries = await SheetEntryService.filterEntries({ id });
      let actualEntryId = id;

      if (existingEntries.length === 0) {
        // Entry not found in sheet_entries, check if it's a sheet_responses.id
        const sheetResponse = await db('sheet_responses').where('id', id).first();
        if (sheetResponse) {
          actualEntryId = sheetResponse.original_entry_id;
          existingEntries = await SheetEntryService.filterEntries({ id: actualEntryId });
        }
      }

      if (existingEntries.length === 0) {
        return res.status(404).json({ message: 'Sheet entry not found' });
      }

      const existingEntry = existingEntries[0];

      // sheet_entries rows are the SHARED master advisory record - one row
      // per advisory, read by every team and by the admin All-Entries view.
      // Editing the master record is an admin action; team members edit
      // their own per-team copy through
      // PUT /api/team-responses/responses/:responseId/draft instead.
      if (req.user.role !== 'admin') {
        return res.status(403).json({
          message: 'Access denied. Only administrators can edit the shared advisory record. Use your team sheet to record your team\'s response.'
        });
      }

      const updatedEntry = await SheetEntryService.updateEntry(actualEntryId, updateData, req.user);

      // Broadcast real-time update to all connected admin clients
      try {
        broadcastToAdmins({
          type: 'entry_updated',
          entryId: id,
          entry: updatedEntry,
          updatedBy: {
            id: req.user.id,
            name: req.user.name,
            email: req.user.email,
            team: req.user.team?.name
          },
          timestamp: new Date().toISOString()
        });
      } catch (sseError) {
        console.warn('Failed to broadcast SSE update:', sseError);
        // Don't fail the request if SSE fails
      }

      res.json({ message: 'Entry updated successfully', entry: updatedEntry });
    } catch (error) {
      console.error('Error updating entry:', error);
      res.status(500).json({ message: 'Failed to update entry', error: error.message });
    }
  },

  async deleteAllEntries(req, res) {
    try {
      if (req.user.role !== 'admin') {
        return res.status(403).json({
          message: 'Access denied. Only administrators can delete all entries.'
        });
      }

      // This wipes every sheet and every entry, irreversibly, and it is
      // reachable from the Upload page behind a single browser confirm()
      // sitting next to the upload button. A mis-click destroys the whole
      // dataset, so the server requires an explicit confirmation token
      // rather than trusting the client-side dialog alone.
      const confirmation = req.query.confirm || req.body?.confirm;
      if (confirmation !== 'DELETE_ALL_ENTRIES') {
        return res.status(400).json({
          message: 'Confirmation required. Re-send with confirm=DELETE_ALL_ENTRIES to permanently delete all sheets and entries.'
        });
      }

      console.warn(`⚠️  DESTRUCTIVE: user ${req.user.id} (${req.user.email}) is deleting ALL sheets and entries`);

      const result = await SheetEntryService.deleteAllEntries();

      res.json({
        message: 'All sheets and their entries deleted successfully',
        deletedCount: result.deletedCount,
        deletedSheets: result.deletedSheets
      });
    } catch (error) {
      console.error('Error deleting all entries:', error);
      res.status(500).json({ message: 'Failed to delete all entries', error: error.message });
    }
  },

  async deleteEntry(req, res) {
    try {
      const { id } = req.params;

      const existingEntries = await SheetEntryService.filterEntries({ id });
      if (existingEntries.length === 0) {
        return res.status(404).json({ message: 'Sheet entry not found' });
      }

      // sheet_entries rows are the SHARED master advisory record - same
      // reasoning as PUT /:id above (updateEntry). The team-ownership check
      // this used to have alone is meaningless here: every sheet is
      // distributed to every team, so it always passed, and any team member
      // could delete the master record for every team at once - a
      // security-relevant advisory would simply vanish from every
      // dashboard, admin view and report with no trace. Verified during the
      // Phase 3 security pass: a plain team_member request deleted an
      // advisory entry it had no special ownership of.
      if (req.user.role !== 'admin') {
        return res.status(403).json({
          message: 'Access denied. Only administrators can delete the shared advisory record.'
        });
      }

      await SheetEntryService.deleteEntry(id);
      res.json({ message: 'Entry deleted successfully' });
    } catch (error) {
      console.error('Error deleting entry:', error);
      res.status(500).json({ message: 'Failed to delete entry', error: error.message });
    }
  },

  async getEntryById(req, res) {
    try {
      const { id } = req.params;

      if (!id || isNaN(id)) {
        return res.status(400).json({ message: 'Invalid entry ID' });
      }

      const entry = await SheetEntryService.getEntryById(parseInt(id));

      // Without this, any authenticated user could read the full detail of
      // any other team's entry just by iterating ids (IDOR/BOLA).
      if (!(await userOwnsSheet(req.user, entry.sheet_id))) {
        return res.status(403).json({ message: 'Access denied. This entry is not assigned to your team.' });
      }

      res.json({ message: 'Entry retrieved successfully', data: entry });
    } catch (error) {
      console.error('Error getting entry:', error);
      if (error.message === 'Entry not found') {
        res.status(404).json({ message: 'Entry not found' });
      } else {
        res.status(500).json({ message: 'Failed to retrieve entry', error: error.message });
      }
    }
  }
};

module.exports = sheetEntryController;
