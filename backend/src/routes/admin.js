const express = require('express');
const router = express.Router();
const { requireAuth, requireRole } = require('../middlewares/auth');
const ReminderService = require('../services/ReminderService');
const SheetEntryService = require('../services/SheetEntryService');
const sheetController = require('../controllers/sheetController');
const teamController = require('../controllers/teamController');
const userController = require('../controllers/userController');
const cisaController = require('../controllers/cisaController');

// Middleware to ensure only admins can access these routes
router.use(requireAuth);
router.use(requireRole(['admin']));

// NOTE: GET /users, POST /users, PATCH /users/:id/status, PUT /users/:id,
// DELETE /users/:id and GET /users/:id/permissions used to be defined here,
// but app.js mounts routes/userManagement.js at the same /api/admin/users
// prefix BEFORE this router, so every one of those exact path+method
// combinations was already fully handled there and these were 100% dead,
// unreachable code (Express never falls through to a second router once
// the first one matches and responds). See routes/userManagement.js for the
// live implementations.
//
// GET /teams/operational, GET /teams, GET /teams/monitoring and
// GET /teams/:teamName/entries also used to be defined here, byte-identical
// to routes/teams.js's own versions of the same endpoints mounted at
// /api/teams - and unlike the /users case above, nothing in the frontend
// ever called the /api/admin copies, so they were just dead duplication.
// Removed; see routes/teams.js for the live versions.

router.put('/users/:id/permissions', userController.updateUserPermissions);
router.patch('/users/:id/team', userController.updateUserTeam);

router.get('/teams/stats', teamController.getTeamStats);

// Manually run the reminder-email check (overdue sheets, overdue patching,
// incomplete compensatory controls) and send one consolidated email per
// affected team member. No scheduler - an admin triggers this on demand.
//
// Pass { dryRun: true } to evaluate everything and get back a preview of who
// would be emailed WITHOUT sending anything - the UI uses this to show a
// confirmation step before an irreversible bulk send.
//
// Responds 200 even if some individual sends failed (that's a send-level
// partial failure, surfaced in the summary, not a request-level error).
router.post('/reminders/run', async (req, res) => {
  try {
    const dryRun = req.body?.dryRun === true;
    const summary = await ReminderService.runReminderCheck({ triggeredBy: req.user, dryRun });
    res.json({ success: true, summary });
  } catch (error) {
    console.error('Error running reminder check:', error);
    res.status(500).json({ error: 'Failed to run reminder check', message: error.message });
  }
});

// NOTE: manual "distribute sheet to teams" used to live here, calling the
// legacy SheetEntryService.distributeSheetToTeams (which clones
// sheet_entries rows with an assigned_team string column). Removed: every
// upload already auto-distributes to all active teams via
// SheetService.distributeToAllTeams (team_sheets + sheet_responses), which
// is what every dashboard/stat/AllEntriesView actually reads. The legacy
// path was unreachable from any live UI and, if ever triggered, would
// insert duplicate sheet_entries rows that inflate Top Vendors/Products
// and total-entries counts without going through the real distribution
// model - actively harmful rather than merely redundant.

router.post('/sheets/:id/push', sheetController.pushSheetToTeam);
router.post('/sheets/:sheetId/assign-to-users', sheetController.assignSheetToUsers);

router.post('/generate-cisa-report', cisaController.generateReport);
router.post('/preview-cisa-advisories', cisaController.previewAdvisories);

// Team sheet management routes
router.get('/team-sheets', async (req, res) => {
  try {
    await sheetController.getAllSheetsWithTeamStatus(req, res);
  } catch (error) {
    res.status(500).json({ error: 'Failed to load team sheets' });
  }
});

router.get('/team-sheets/:id/:teamKey', async (req, res) => {
  try {
    await sheetController.getTeamSheetData(req, res);
  } catch (error) {
    console.error('❌ Error in admin team sheet route:', error);
    res.status(500).json({ error: 'Failed to load team sheet data' });
  }
});

// Get all entries from all teams across all sheets
router.get('/all-entries', async (req, res) => {
  try {
    const entries = await SheetEntryService.getAllEntriesForAdmin();
    res.json({ success: true, entries, count: entries.length });
  } catch (error) {
    console.error('❌ Error fetching all entries:', error);
    res.status(500).json({ success: false, message: 'Failed to fetch entries', error: error.message });
  }
});

module.exports = router;
