const express = require('express');
const router = express.Router();
const sheetController = require('../controllers/sheetController');
const { auth, requireAdmin, requirePermission, requireAnyPermission } = require('../middlewares/auth');
const { uploadMiddleware } = require('../middlewares/uploadMiddleware');

// All sheet routes require authentication
router.use(auth);

// `read_sheets` is seeded to team_member (seeds/001:88), and the routes below
// use it to guard views that aggregate across every team - live view, all
// teams' responses, another team's sheet data. Verified during the audit: a
// plain team_member pulled /live-view and received 400KB covering all seven
// teams, exposing which of every team's systems are unpatched and for how
// long. `read_sheets` legitimately means "may read sheets", so rather than
// re-seeding permissions (which would change behaviour for every role at
// once) these specific cross-team views additionally require admin.
const requireAdminForCrossTeamView = requireAdmin;

// Admin-only routes for sheet management
router.get('/', requirePermission('read_sheets'), sheetController.getAllSheets);
router.get('/team-status-summary', requireAdminForCrossTeamView, requirePermission('read_sheets'), sheetController.getAllSheetsWithTeamStatus);
router.get('/filtered', requirePermission('filter_sheet_data'), sheetController.getSheetsWithFilters);
router.post('/', 
    requirePermission('create_sheets'),
    uploadMiddleware,
    sheetController.createMonthlySheet
);
router.get('/current-month', requireAnyPermission(['read_sheets', 'fill_sheets']), sheetController.getCurrentMonthSheets);
router.get('/status/:status', requirePermission('read_sheets'), sheetController.getSheetsByStatus);

// Monthly summary routes (Admin only)
router.get('/summary/:year/:month', requirePermission('read_sheets'), sheetController.getMonthlySheetSummary);

// Team member routes - get sheets assigned to their team
router.get('/my-team', requireAnyPermission(['fill_sheets', 'read_sheets']), sheetController.getMyTeamSheets);

// Sheet-specific routes
router.get('/:id', requireAnyPermission(['read_sheets', 'fill_sheets']), sheetController.getSheetById);
router.get('/:id/filtered-data', requirePermission('filter_sheet_data'), sheetController.getFilteredSheetData);
router.put('/:id', requirePermission('update_sheets'), sheetController.updateSheet);
router.delete('/:id', requirePermission('delete_sheets'), sheetController.deleteSheet);

// Admin-only distribution routes
router.post('/:id/distribute', requirePermission('distribute_sheets'), sheetController.distributeSheetToTeams);
router.post('/:id/distribute-all', requirePermission('distribute_sheets'), sheetController.distributeToAllTeams);

// NOTE: POST /:id/distribute-operational used to live here, calling
// sheetController.distributeSheetToOperationalTeams ->
// SheetEntryService.distributeSheetToTeams. Removed: that legacy path
// clones sheet_entries rows tagged with the abandoned `assigned_team`
// string column, a model no dashboard/stat/AllEntriesView reads (they all
// go through team_sheets + sheet_responses, the model distributeToAllTeams
// above actually writes). No frontend ever called this route; if it had
// been, it would silently duplicate every entry per team and inflate every
// entry-count stat in the app - actively harmful, not just redundant. Same
// reasoning as the sibling admin.js cleanup above it.

// Team member routes for working with sheets
router.post('/:id/start', requireAnyPermission(['fill_sheets']), sheetController.startTeamSheet);
router.post('/:id/submit', requireAnyPermission(['fill_sheets']), sheetController.submitTeamSheet);

// Admin-only response viewing and export
router.get('/:id/responses', requireAdminForCrossTeamView, requirePermission('read_sheets'), sheetController.getSheetResponses);
router.get('/:id/export', requireAnyPermission(['export_sheet_data']), sheetController.exportSheetData);

// Admin-only team-specific sheet views
router.get('/:id/team-views', requireAdminForCrossTeamView, requirePermission('read_sheets'), sheetController.getSheetByTeams);
router.get('/:id/team/:teamId', requireAdminForCrossTeamView, requirePermission('read_sheets'), sheetController.getSheetForTeam);
router.get('/:id/team-data/:teamKey', requireAdminForCrossTeamView, requirePermission('read_sheets'), sheetController.getTeamSheetDataByKey);
router.get('/:id/team-id/:teamId', requireAnyPermission(['read_sheets', 'fill_sheets']), sheetController.getTeamSheetDataById);

// Admin-only live viewing routes
router.get('/:id/live-view', requireAdminForCrossTeamView, requirePermission('read_sheets'), sheetController.getAdminLiveView);
router.get('/:id/progress-summary', requireAdminForCrossTeamView, requirePermission('read_sheets'), sheetController.getSheetProgressSummary);
router.get('/:id/team/:teamId/live-updates', requireAdminForCrossTeamView, requirePermission('read_sheets'), sheetController.getTeamLiveUpdates);

module.exports = router;
