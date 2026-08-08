const express = require('express');
const router = express.Router();
const sheetEntryController = require('../controllers/sheetEntryController');
const { auth } = require('../middlewares/auth');
const { uploadMiddleware } = require('../middlewares/uploadMiddleware');
const { requireTeamSheetAccess } = require('../middlewares/teamScope');

/**
 * @route POST /api/sheet-entries/upload
 * @desc Upload and process a sheet file (Excel/CSV)
 * @access Admin only
 */
router.post('/upload', auth, uploadMiddleware, sheetEntryController.uploadSheet);

/**
 * @route GET /api/sheet-entries
 * @desc Get all sheet entries from database, scoped to the caller's team
 * @access Private
 */
router.get('/', auth, sheetEntryController.getAllEntries);

/**
 * @route POST /api/sheet-entries/filter
 * @desc Filter sheet entries with POST body
 * @access Private
 */
router.post('/filter', auth, sheetEntryController.filterEntriesPost);

/**
 * @route GET /api/sheet-entries/stats
 * @desc Get statistics about sheet entries
 * @access Private
 */
router.get('/stats', auth, sheetEntryController.getStats);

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
router.get('/filter', auth, sheetEntryController.filterEntriesGet);

/**
 * @route GET /api/sheet-entries/sheet/:sheetId
 * @desc Get all entries for a specific sheet
 * @access Private (own team, or admin)
 */
router.get('/sheet/:sheetId', auth, requireTeamSheetAccess('sheetId'), sheetEntryController.getEntriesForSheet);

/**
 * @route PUT /api/sheet-entries/:id
 * @desc Update a specific sheet entry (shared master record - admin only)
 * @access Admin only
 */
router.put('/:id', auth, sheetEntryController.updateEntry);

/**
 * @route DELETE /api/sheet-entries/all
 * @desc Delete all sheet entries from database
 * @access Admin only
 */
router.delete('/all', auth, sheetEntryController.deleteAllEntries);

/**
 * @route DELETE /api/sheet-entries/:id
 * @desc Delete a specific sheet entry
 * @access Private (own team, or admin)
 */
router.delete('/:id', auth, sheetEntryController.deleteEntry);

/**
 * @route GET /api/sheet-entries/:id
 * @desc Get a single entry by ID with detailed information
 * @access Private (own team, or admin)
 */
router.get('/:id', auth, sheetEntryController.getEntryById);

module.exports = router;
