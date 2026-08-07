
const express = require('express');
const router = express.Router();
const { requireAuth, requireRole } = require('../middlewares/auth');
const UserManagementService = require('../services/UserManagementService');
const SheetEntryService = require('../services/SheetEntryService');
const TeamService = require('../services/TeamService');
const CISAService = require('../services/CISAService');
const ReminderService = require('../services/ReminderService');
const { requirePermission } = require('../middlewares/rbac');
const db = require('../config/db');
const sheetController = require('../controllers/sheetController');

// Middleware to ensure only admins can access these routes
router.use(requireAuth);
router.use(requireRole(['admin']));

// NOTE: GET /users, POST /users, PATCH /users/:id/status, PUT /users/:id,
// DELETE /users/:id and GET /users/:id/permissions used to be defined here,
// but app.js mounts routes/userManagement.js at the same /api/admin/users
// prefix BEFORE this router, so every one of those exact path+method
// combinations was already fully handled there and these were 100% dead,
// unreachable code (Express never falls through to a second router once
// the first one matches and responds). Removed to stop them shadowing each
// other and confusing anyone editing user-management behavior in the
// wrong place. See routes/userManagement.js for the live implementations.

// Update user permissions
router.put('/users/:id/permissions', async (req, res) => {
  try {
    const { id } = req.params;
    const { permissions } = req.body;
    
    if (!Array.isArray(permissions)) {
      return res.status(400).json({ error: 'Permissions must be an array' });
    }

    await UserManagementService.updateUserPermissions(id, permissions);
    res.json({ message: 'User permissions updated successfully' });
  } catch (error) {
    console.error('Error updating user permissions:', error);
    res.status(500).json({ error: 'Failed to update user permissions' });
  }
});

// Team Management Routes

// Get all operational teams
router.get('/teams/operational', async (req, res) => {
  try {
    const teams = TeamService.getOperationalTeams();
    res.json(teams);
  } catch (error) {
    console.error('Error getting operational teams:', error);
    res.status(500).json({ error: 'Failed to get operational teams' });
  }
});

// Get all active teams (with IDs)
router.get('/teams', async (req, res) => {
  try {
    const teams = await TeamService.getActiveTeams();
    res.json(teams);
  } catch (error) {
    console.error('Error getting active teams:', error);
    res.status(500).json({ error: 'Failed to get active teams' });
  }
});

// Get team statistics for admin monitoring
router.get('/teams/stats', async (req, res) => {
  try {
    const teamStats = await SheetEntryService.getAllTeamStats();
    res.json(teamStats);
  } catch (error) {
    console.error('Error getting team statistics:', error);
    res.status(500).json({ error: 'Failed to get team statistics' });
  }
});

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

// Manual push sheet to specific team
router.post('/sheets/:id/push', sheetController.pushSheetToTeam);

// Assign sheet to specific users
router.post('/sheets/:sheetId/assign-to-users', async (req, res) => {
  try {
    const { sheetId } = req.params;
    const { userIds } = req.body;
    const assignedBy = req.user.id;

    if (!userIds || !Array.isArray(userIds) || userIds.length === 0) {
      return res.status(400).json({ error: 'User IDs array is required' });
    }

    console.log(`Admin ${req.user.username} is assigning sheet ${sheetId} to users:`, userIds);

    const result = await UserManagementService.assignSheetToUsers(parseInt(sheetId), userIds, assignedBy);
    
    res.json({
      message: `Sheet successfully assigned to ${userIds.length} users`,
      result
    });
  } catch (error) {
    console.error('Error assigning sheet to users:', error);
    let statusCode = 500;
    if (error.message.includes('not found')) statusCode = 404;
    else if (error.message.includes('No valid users')) statusCode = 400;
    res.status(statusCode).json({ error: error.message });
  }
});

// Get entries for admin monitoring across all teams
router.get('/teams/monitoring', async (req, res) => {
  try {
    const filters = {
      search: req.query.search,
      status: req.query.status,
      vendor: req.query.vendor,
      deployed_in_ke: req.query.deployed_in_ke
    };

    const teamData = await SheetEntryService.getEntriesForAdminMonitoring(filters);
    res.json(teamData);
  } catch (error) {
    console.error('Error getting entries for admin monitoring:', error);
    res.status(500).json({ error: 'Failed to get entries for admin monitoring' });
  }
});

// Get entries for a specific team (admin view)
router.get('/teams/:teamName/entries', async (req, res) => {
  try {
    const { teamName } = req.params;
    
    const filters = {
      search: req.query.search,
      status: req.query.status,
      vendor: req.query.vendor,
      deployed_in_ke: req.query.deployed_in_ke,
      page: parseInt(req.query.page) || 1,
      limit: parseInt(req.query.limit) || 50,
      sortBy: req.query.sortBy || 'id',
      sortOrder: req.query.sortOrder || 'asc'
    };

    const entries = await SheetEntryService.getEntriesByTeam(teamName, filters);
    res.json(entries);
  } catch (error) {
    console.error(`Error getting entries for team ${req.params.teamName}:`, error);
    res.status(500).json({ error: `Failed to get entries for team ${req.params.teamName}` });
  }
});

// Update user team assignment. `users` has no `team` string column - team
// membership lives entirely in `users.team_id` (FK to teams.id), which is
// what every other consumer (team_products, team_sheets, admin/teams/stats
// user counts) actually reads. This used to hardcode a 3-team allowlist
// and write a non-existent `team` column, so every assignment failed with
// a DB error, and newer teams (Cyber Security, Networking, IT, SCADA/OT)
// were rejected outright even when the column issue is fixed.
router.patch('/users/:id/team', async (req, res) => {
  try {
    const { id } = req.params;
    const { team } = req.body;

    let teamId = null;
    if (team) {
      const teamRecord = await db('teams')
        .whereRaw('LOWER(name) = LOWER(?)', [String(team).trim()])
        .where('is_active', true)
        .first();

      if (!teamRecord) {
        return res.status(400).json({ error: `Invalid team: "${team}" is not an active team` });
      }
      teamId = teamRecord.id;
    }

    const updatedUser = await UserManagementService.updateUser(id, { team_id: teamId });

    res.json({
      message: 'User team assignment updated successfully',
      user: { ...updatedUser, password: undefined }
    });
  } catch (error) {
    console.error('Error updating user team:', error);
    res.status(500).json({ error: 'Failed to update user team assignment' });
  }
});



// Generate CISA Advisory Excel Report
router.post('/generate-cisa-report', async (req, res) => {
  try {
    const { month, year } = req.body;
    
    // Validate inputs
    if (!month || !year) {
      return res.status(400).json({ 
        error: 'Month and year are required' 
      });
    }
    
    if (month < 1 || month > 12) {
      return res.status(400).json({ 
        error: 'Month must be between 1 and 12' 
      });
    }
    
    if (year < 2020 || year > new Date().getFullYear() + 1) {
      return res.status(400).json({ 
        error: 'Please provide a valid year' 
      });
    }
    
    console.log(`🔄 Admin ${req.user.email} requested CISA report for ${month}/${year}`);
    
    // Generate the report
    const report = await CISAService.generateMonthlyReport(month, year);
    
    // Set headers for file download
    res.setHeader('Content-Type', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
    res.setHeader('Content-Disposition', `attachment; filename="${report.filename}"`);
    // res.setHeader('Content-Length', report.buffer.length);
    
    console.log(`✅ CISA report generated: ${report.filename} (${report.count} advisories)`);
    
    // Send the Excel file
    res.send(report.buffer);
    
  } catch (error) {
    console.error('Error generating CISA report:', error);
    res.status(500).json({ 
      error: 'Failed to generate CISA report',
      message: error.message 
    });
  }
});

// Get CISA Advisory Preview (without generating file)
router.post('/preview-cisa-advisories', async (req, res) => {
  try {
    const { month, year, page: rawPage, pageSize: rawPageSize } = req.body;
    const page = Math.max(parseInt(rawPage || 1, 10), 1);
    const pageSize = Math.min(Math.max(parseInt(rawPageSize || 10, 10), 1), 100);
    
    // Validate inputs
    if (!month || !year) {
      return res.status(400).json({ 
        error: 'Month and year are required' 
      });
    }
    
    if (month < 1 || month > 12) {
      return res.status(400).json({ 
        error: 'Month must be between 1 and 12' 
      });
    }
    
    console.log(`👀 Admin ${req.user.email} requested CISA advisory preview for ${month}/${year}`);
    
    // Just scrape the advisories without generating Excel
    const advisories = await CISAService.scrapeAdvisories(month, year);

    const totalFound = advisories.length;
    const totalPages = Math.max(Math.ceil(totalFound / pageSize), 1);
    const startIndex = (page - 1) * pageSize;
    const endIndex = startIndex + pageSize;
    const pageItems = advisories.slice(startIndex, endIndex);

    res.json({
      month: CISAService.getMonthName(month),
      year,
      count: pageItems.length,
      totalFound,
      page,
      pageSize,
      totalPages,
      advisories: pageItems
    });
    
  } catch (error) {
    console.error('Error previewing CISA advisories:', error);
    res.status(500).json({ 
      error: 'Failed to preview CISA advisories',
      message: error.message 
    });
  }
});

// Team sheet management routes
router.get('/team-sheets', async (req, res) => {
  try {
    const sheets = await sheetController.getAllSheetsWithTeamStatus(req, res);
  } catch (error) {
    res.status(500).json({ error: 'Failed to load team sheets' });
  }
});

router.get('/team-sheets/:id/:teamKey', async (req, res) => {
  try {
    console.log('🔄 Admin team sheet request:', {
      id: req.params.id,
      teamKey: req.params.teamKey,
      user: req.user?.id
    });
    
    await sheetController.getTeamSheetData(req, res);
  } catch (error) {
    console.error('❌ Error in admin team sheet route:', error);
    res.status(500).json({ error: 'Failed to load team sheet data' });
  }
});

// Get all entries from all teams across all sheets
router.get('/all-entries', requirePermission('read_sheets'), async (req, res) => {
  try {
    console.log('🔍 Fetching all entries for admin view...');

    // Get all entries with sheet information
    const entries = await db('sheet_entries as se')
      .leftJoin('sheets as s', 'se.sheet_id', 's.id')
      .select([
        'se.id',
        'se.product_name',
        'se.oem_vendor',
        'se.risk_level',
        'se.cve',
        'se.deployed_in_ke',
        'se.source',
        'se.created_at',
        'se.updated_at',
        'se.sheet_id',
        's.title as sheet_title',
        's.month_year as sheet_month_year'
      ])
      .orderBy('se.id', 'desc');

    // Get team assignments for each sheet
    const teamAssignments = await db('team_sheets as ts')
      .join('teams as t', 'ts.team_id', 't.id')
      .select([
        'ts.sheet_id',
        't.name as team_name',
        't.id as team_id'
      ]);

    // Get sheet responses
    const sheetResponses = await db('sheet_responses as sr')
      .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
      .select([
        'sr.team_sheet_id',
        'sr.status',
        'sr.comments',
        'sr.implementation_date'
      ]);

    // Create a map for quick lookups
    const teamMap = new Map();
    teamAssignments.forEach(ta => {
      if (!teamMap.has(ta.sheet_id)) {
        teamMap.set(ta.sheet_id, []);
      }
      teamMap.get(ta.sheet_id).push(ta);
    });

    const responseMap = new Map();
    sheetResponses.forEach(sr => {
      responseMap.set(sr.team_sheet_id, sr);
    });

    console.log(`✅ Found ${entries.length} entries`);

    // Process entries to ensure consistent data structure
    const processedEntries = entries.map(entry => {
      // Get teams assigned to this sheet
      const teams = teamMap.get(entry.sheet_id) || [];
      const primaryTeam = teams[0]; // Use first team as primary
      
      // Get response data for this entry (simplified approach)
      const responseData = teams.length > 0 ? responseMap.get(teams[0].team_id) : null;
      
      return {
        id: entry.id,
        product_name: entry.product_name,
        oem_vendor: entry.oem_vendor,
        risk_level: entry.risk_level,
        cve: entry.cve,
        deployed_in_ke: entry.deployed_in_ke || 'N',
        source: entry.source,
        created_at: entry.created_at,
        updated_at: entry.updated_at,
        sheet_id: entry.sheet_id,
        sheet_title: entry.sheet_title,
        sheet_month_year: entry.sheet_month_year,
        team_name: primaryTeam ? primaryTeam.team_name : 'Unassigned',
        team_id: primaryTeam ? primaryTeam.team_id : null,
        status: responseData ? responseData.status : 'pending',
        comments: responseData ? responseData.comments : null,
        implementation_date: responseData ? responseData.implementation_date : null
      };
    });

    res.json({
      success: true,
      entries: processedEntries,
      count: processedEntries.length
    });

  } catch (error) {
    console.error('❌ Error fetching all entries:', error);
    res.status(500).json({
      success: false,
      message: 'Failed to fetch entries',
      error: error.message
    });
  }
});

module.exports = router;
