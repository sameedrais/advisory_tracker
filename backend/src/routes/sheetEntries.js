const express = require('express');
const router = express.Router();
const path = require('path');
const SheetEntryService = require('../services/SheetEntryService');
const SheetService = require('../services/SheetService');
const FileProcessingService = require('../services/FileProcessingService');
const { auth } = require('../middlewares/auth');
const { uploadMiddleware } = require('../middlewares/uploadMiddleware');
const { broadcastToAdmins } = require('./sse'); // Import SSE broadcasting

/**
 * Restrict a merged entry list to the caller's own team.
 *
 * GET /, GET /filter and POST /filter previously returned the entire dataset
 * to any authenticated user - 2254 rows spanning all seven teams, including
 * every other team's patching status, comments and compensating controls.
 * Admins still see everything; everyone else sees only their own team's rows.
 * getAllEntries() already exposes `team_id` per row, so this needs no query
 * change.
 */
function scopeEntriesToTeam(entries, user) {
    if (!Array.isArray(entries) || user.role === 'admin') {
        return entries;
    }
    if (!user.team_id) {
        return [];
    }
    return entries.filter(entry => Number(entry.team_id) === Number(user.team_id));
}

/**
 * @route POST /api/sheet-entries/upload
 * @desc Upload and process a sheet file (Excel/CSV)
 * @access Private
 */
router.post('/upload', auth, uploadMiddleware, async (req, res) => {
    try {
        // Check if user has admin role
        if (req.user.role !== 'admin') {
            return res.status(403).json({ 
                message: 'Access denied. Only administrators can upload sheets.' 
            });
        }

        console.log('File upload request received');
        
        if (!req.file) {
            console.log('No file uploaded');
            return res.status(400).json({ message: 'No file uploaded' });
        }

        console.log('File details:', {
            originalname: req.file.originalname,
            filename: req.file.filename,
            path: req.file.path,
            size: req.file.size
        });

        // Process the uploaded file
        const fileExtension = path.extname(req.file.originalname).toLowerCase();
        console.log('Processing file with extension:', fileExtension);
        
        // Create a proper sheet first
        const { month, year } = req.body;
        const monthYear = month && year ? `${year}-${month.padStart(2, '0')}` : new Date().toISOString().slice(0, 7);
        
        // Create sheet data
        const sheetData = {
            title: `Monthly Advisory Report - ${monthYear}`,
            description: `Uploaded sheet for ${monthYear}`,
            month_year: `${monthYear}-01`
        };
        
        // Create the sheet using SheetService (this will process the file)
        const sheetResult = await SheetService.createMonthlySheet(sheetData, req.user.id, {
            originalName: req.file.originalname,
            path: req.file.path,
            extension: path.extname(req.file.originalname).toLowerCase()
        });
        
        const sheetId = sheetResult.sheet.id;
        console.log('File processed successfully:', {
            sheetId: sheetId,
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

        // Previously every failure returned 500 with `details: error.stack`,
        // leaking internal file paths, table/column names and query shape to
        // the client - and telling the user the server broke when in fact
        // their file was invalid. Classify instead: a bad file or a duplicate
        // month are client errors.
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
});

/**
 * @route GET /api/sheet-entries
 * @desc Get all sheet entries from database
 * @access Private
 */
router.get('/', auth, async (req, res) => {
    try {
        const entries = await SheetEntryService.getAllEntries();
        res.json(scopeEntriesToTeam(entries, req.user));
    } catch (error) {
        console.error('Error getting all entries:', error);
        res.status(500).json({ 
            message: 'Failed to retrieve entries', 
            error: error.message 
        });
    }
});

/**
 * @route POST /api/sheet-entries/filter
 * @desc Filter sheet entries with POST body
 * @access Private
 */
router.post('/filter', auth, async (req, res) => {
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
        res.status(500).json({ 
            message: 'Failed to filter entries', 
            error: error.message 
        });
    }
});

/**
 * @route GET /api/sheet-entries/stats
 * @desc Get statistics about sheet entries
 * @access Private
 */
router.get('/stats', auth, async (req, res) => {
    try {
        const stats = await SheetEntryService.getEntryStats();
        res.json(stats);
    } catch (error) {
        console.error('Error getting entry statistics:', error);
        res.status(500).json({ 
            message: 'Failed to retrieve statistics', 
            error: error.message 
        });
    }
});

/**
 * @route GET /api/sheet-entries/filter
 * @desc Filter sheet entries based on query parameters
 * @access Private
 * @queryParams {string} deployed_in_ke - Filter by deployment status (Yes/No)
 * @queryParams {string} status - Filter by status (Completed/In Progress/Pending)
 * @queryParams {string} team - Filter by team
 * @queryParams {string} location - Filter by location
 * @queryParams {string} product_name - Filter by product name
 * @queryParams {string} vendor - Filter by vendor/OEM name (uses oem_vendor field)
 * @queryParams {number} vendor_id - Filter by vendor ID
 * @queryParams {number} product_id - Filter by product ID
 */
router.get('/filter', auth, async (req, res) => {
    try {
        const filters = {};
        
        // Build filter object from query parameters
        if (req.query.deployed_in_ke) {
            filters.deployed_in_ke = req.query.deployed_in_ke;
        }
        
        if (req.query.status) {
            filters.status = req.query.status;
        }
        
        if (req.query.team) {
            filters.team = req.query.team;
        }
        
        if (req.query.location) {
            filters.location = req.query.location;
        }

        if (req.query.site) {
            filters.site = req.query.site;
        }

        if (req.query.product_name) {
            filters.product_name = req.query.product_name;
        }

        if (req.query.vendor_name) {
            filters.vendor_name = req.query.vendor_name;
        }

        if (req.query.vendor) {
            filters.vendor = req.query.vendor;
        }

        if (req.query.source) {
            filters.source = req.query.source;
        }

        if (req.query.cve) {
            filters.cve = req.query.cve;
        }

        if (req.query.risk_level) {
            filters.risk_level = req.query.risk_level;
        }

        if (req.query.month) {
            filters.month = req.query.month;
        }

        if (req.query.year) {
            filters.year = req.query.year;
        }

        if (req.query.vendor_id) {
            filters.vendor_id = req.query.vendor_id;
        }

        if (req.query.product_id) {
            filters.product_id = req.query.product_id;
        }
        
        console.log('🔍 Applying filters:', filters);
        const allEntries = await SheetEntryService.filterEntries(filters);
        const entries = scopeEntriesToTeam(allEntries, req.user);
        console.log(`✅ Filter returned ${entries.length} entries`);

        res.json(entries);
    } catch (error) {
        console.error('Error filtering entries:', error);
        res.status(500).json({ 
            message: 'Failed to filter entries', 
            error: error.message 
        });
    }
});

/**
 * @route GET /api/sheet-entries/sheet/:sheetId
 * @desc Get all entries for a specific sheet
 * @access Private
 */
router.get('/sheet/:sheetId', auth, async (req, res) => {
    try {
        const { sheetId } = req.params;

        // Same team-isolation rule as PUT/DELETE /:id below - without this,
        // any authenticated user (any team) could read another team's entries
        // for a sheet just by knowing/guessing its sheetId (IDOR/BOLA).
        if (req.user.role !== 'admin') {
            const teamAssignment = await require('../config/db')('team_sheets')
                .where('sheet_id', sheetId)
                .where('team_id', req.user.team_id)
                .first();

            if (!teamAssignment) {
                return res.status(403).json({
                    message: 'Access denied. This sheet is not assigned to your team.'
                });
            }
        }

        const entries = await SheetEntryService.filterEntries({ sheet_id: sheetId });
        res.json(entries);
    } catch (error) {
        console.error('Error getting entries for sheet:', error);
        res.status(500).json({ 
            message: 'Failed to retrieve entries for sheet', 
            error: error.message 
        });
    }
});

/**
 * @route PUT /api/sheet-entries/:id
 * @desc Update a specific sheet entry
 * @access Private
 */
router.put('/:id', auth, async (req, res) => {
    try {
        const { id } = req.params;
        const updateData = req.body;
        
        console.log(`🔄 PUT /api/sheet-entries/${id} called by user ${req.user.email} (${req.user.role})`);
        console.log('📝 Update data:', JSON.stringify(updateData, null, 2));
        
        // Validate that the entry exists
        console.log('🔍 Checking if entry exists...');
        let existingEntries = await SheetEntryService.filterEntries({ id });
        let actualEntryId = id;
        
        if (existingEntries.length === 0) {
            // Entry not found in sheet_entries, check if it's a sheet_responses.id
            console.log('🔍 Entry not found in sheet_entries, checking if it\'s a sheet_responses.id...');
            const sheetResponse = await require('../config/db')('sheet_responses')
                .where('id', id)
                .first();
                
            if (sheetResponse) {
                console.log('✅ Found sheet_response with id:', id, '-> original_entry_id:', sheetResponse.original_entry_id);
                actualEntryId = sheetResponse.original_entry_id;
                existingEntries = await SheetEntryService.filterEntries({ id: actualEntryId });
            }
        }
        
        if (existingEntries.length === 0) {
            console.log('❌ Entry not found in either table');
            return res.status(404).json({ message: 'Sheet entry not found' });
        }
        
        const existingEntry = existingEntries[0];
        console.log('✅ Entry found:', existingEntry.id, existingEntry.product_name);
        
        // sheet_entries rows are the SHARED master advisory record - one row
        // per advisory, read by every team and by the admin All-Entries view.
        // They are not team-scoped, so the previous check here ("is this
        // entry's sheet assigned to my team?") authorised nothing: every
        // sheet is distributed to every team, so it always passed and any
        // team member could rewrite product_name/cve/risk_level for all
        // teams at once.
        //
        // Team members edit their own per-team copy through
        // PUT /api/team-responses/responses/:responseId/draft, which is
        // correctly scoped. Editing the master record is an admin action.
        if (req.user.role !== 'admin') {
            console.log('❌ Access denied - non-admin cannot edit the shared master entry');
            return res.status(403).json({
                message: 'Access denied. Only administrators can edit the shared advisory record. Use your team sheet to record your team\'s response.'
            });
        }
        
        // Update the entry with user information for notifications
        console.log('💾 Calling SheetEntryService.updateEntry...');
        const updatedEntry = await SheetEntryService.updateEntry(actualEntryId, updateData, req.user);
        console.log('✅ Entry updated successfully:', updatedEntry.id);
        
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
            console.log(`📡 Broadcasted entry update for entry ${id} by user ${req.user.email}`);
        } catch (sseError) {
            console.warn('Failed to broadcast SSE update:', sseError);
            // Don't fail the request if SSE fails
        }
        
        res.json({
            message: 'Entry updated successfully',
            entry: updatedEntry
        });
    } catch (error) {
        console.error('❌ Error updating entry:', error);
        console.error('Stack trace:', error.stack);
        res.status(500).json({ 
            message: 'Failed to update entry', 
            error: error.message 
        });
    }
});

/**
 * @route DELETE /api/sheet-entries/all
 * @desc Delete all sheet entries from database
 * @access Admin only
 */
router.delete('/all', auth, async (req, res) => {
    try {
        // Check if user has admin role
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

        console.log(`Admin ${req.user.username} is deleting all sheet entries`);
        
        const result = await SheetEntryService.deleteAllEntries();

        console.log(`Successfully deleted ${result.deletedSheets} sheets (${result.deletedCount} entries)`);

        res.json({
            message: 'All sheets and their entries deleted successfully',
            deletedCount: result.deletedCount,
            deletedSheets: result.deletedSheets
        });
    } catch (error) {
        console.error('Error deleting all entries:', error);
        res.status(500).json({ 
            message: 'Failed to delete all entries', 
            error: error.message 
        });
    }
});

/**
 * @route DELETE /api/sheet-entries/:id
 * @desc Delete a specific sheet entry
 * @access Private
 */
router.delete('/:id', auth, async (req, res) => {
    try {
        const { id } = req.params;

        // Validate that the entry exists
        const existingEntries = await SheetEntryService.filterEntries({ id });
        if (existingEntries.length === 0) {
            return res.status(404).json({ message: 'Sheet entry not found' });
        }

        // Team isolation: same check as PUT /:id above - only admins or
        // users from a team the entry's sheet was actually distributed to
        // may delete it. This was missing here, so any authenticated user
        // could delete any entry from any team's sheet by id.
        if (req.user.role !== 'admin') {
            const teamAssignment = await require('../config/db')('team_sheets')
                .where('sheet_id', existingEntries[0].sheet_id)
                .where('team_id', req.user.team_id)
                .first();

            if (!teamAssignment) {
                return res.status(403).json({
                    message: 'Access denied. This entry is not assigned to your team.'
                });
            }
        }

        // Delete the entry
        await SheetEntryService.deleteEntry(id);
        res.json({ message: 'Entry deleted successfully' });
    } catch (error) {
        console.error('Error deleting entry:', error);
        res.status(500).json({
            message: 'Failed to delete entry',
            error: error.message
        });
    }
});

/**
 * @route GET /api/sheet-entries/:id
 * @desc Get a single entry by ID with detailed information
 * @access Private
 */
router.get('/:id', auth, async (req, res) => {
    try {
        const { id } = req.params;
        
        if (!id || isNaN(id)) {
            return res.status(400).json({ message: 'Invalid entry ID' });
        }

        const entry = await SheetEntryService.getEntryById(parseInt(id));

        // Same team-isolation rule as PUT/DELETE /:id above - without this,
        // any authenticated user could read the full detail of any other
        // team's entry just by iterating ids (IDOR/BOLA).
        if (req.user.role !== 'admin') {
            const teamAssignment = await require('../config/db')('team_sheets')
                .where('sheet_id', entry.sheet_id)
                .where('team_id', req.user.team_id)
                .first();

            if (!teamAssignment) {
                return res.status(403).json({ message: 'Access denied. This entry is not assigned to your team.' });
            }
        }

        res.json({
            message: 'Entry retrieved successfully',
            data: entry
        });
    } catch (error) {
        console.error('Error getting entry:', error);
        if (error.message === 'Entry not found') {
            res.status(404).json({ message: 'Entry not found' });
        } else {
            res.status(500).json({ 
                message: 'Failed to retrieve entry', 
                error: error.message 
            });
        }
    }
});

module.exports = router;
