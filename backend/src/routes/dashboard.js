const express = require('express');
const router = express.Router();
const db = require('../config/db');
const { requireAuth, requireRole } = require('../middlewares/auth');

// Every team distributed a sheet gets its own sheet_responses row per entry
// (see SheetResponse.initializeTeamResponses), and that row's deployed_in_ke
// / current_status is what actually moves as a team works a patch - the
// columns on sheet_entries itself are just the frozen import-time values.
// This subquery picks the latest response per (team, entry) pair so
// aggregates below reflect current state even if a row was ever duplicated.
function latestTeamResponseSubquery() {
  return db('sheet_responses')
    .distinctOn(['team_sheet_id', 'original_entry_id'])
    .select('team_sheet_id', 'original_entry_id', 'current_status', 'deployed_in_ke')
    .orderBy('team_sheet_id', 'asc')
    .orderBy('original_entry_id', 'asc')
    .orderBy('updated_at', 'desc');
}

// deployed_in_ke has historically been written as both 'Y'/'N' (raw Excel
// import) and 'Yes'/'No' (auto-flag / manual team edit), so match both.
const KE_YES_CLAUSE = `
  LOWER(COALESCE(NULLIF(latest_response.deployed_in_ke, ''), NULLIF(sheet_entries.deployed_in_ke, ''), '')) IN ('y', 'yes')
`;

// Prefer the latest team response status, fall back to whatever is on the
// entry itself. Entries whose effective status is "Completed" are excluded
// from "at risk" style aggregates, since the team has finished patching them.
const NOT_COMPLETED_CLAUSE = `
  COALESCE(
    NULLIF(latest_response.current_status, ''),
    NULLIF(sheet_entries.current_status, ''),
    NULLIF(sheet_entries.status, '')
  ) IS DISTINCT FROM 'Completed'
`;

// Single source of truth for "a vulnerable product on KE, still
// outstanding": one row per team distributed the sheet (team_sheets) x one
// advisory entry, where that team's effective deployed_in_ke is Yes and
// effective status isn't Completed yet. Risk Overview, Advisories by Team,
// Top Vendors and Top Products all group this same base query, so they
// always agree with each other and shrink together as teams patch.
function vulnerableOutstandingBaseQuery() {
  return db('sheet_entries')
    .join('team_sheets', 'team_sheets.sheet_id', 'sheet_entries.sheet_id')
    .leftJoin(latestTeamResponseSubquery().as('latest_response'), function () {
      this.on('latest_response.team_sheet_id', '=', 'team_sheets.id')
          .andOn('latest_response.original_entry_id', '=', 'sheet_entries.id');
    })
    .whereNotNull('sheet_entries.risk_level')
    .andWhere('sheet_entries.risk_level', '!=', '')
    .whereRaw(KE_YES_CLAUSE)
    .whereRaw(NOT_COMPLETED_CLAUSE);
}

// Get dashboard statistics for admin
router.get('/stats', requireAuth, requireRole(['admin']), async (req, res) => {
  try {
    // Get vendor statistics from sheet entries
    const vendorStats = await db('sheet_entries')
      .select('oem_vendor')
      .whereNotNull('oem_vendor')
      .andWhere('oem_vendor', '!=', '')
      .groupBy('oem_vendor')
      .count('* as count');

    // Get product statistics from sheet entries
    const productStats = await db('sheet_entries')
      .select('product_name')
      .whereNotNull('product_name')
      .andWhere('product_name', '!=', '')
      .groupBy('product_name')
      .count('* as count');

    // Get risk level statistics
    const riskStats = await db('sheet_entries')
      .select('risk_level')
      .whereNotNull('risk_level')
      .andWhere('risk_level', '!=', '')
      .groupBy('risk_level')
      .count('* as count');

    // Get status statistics
    const statusStats = await db('sheet_entries')
      .select('status')
      .whereNotNull('status')
      .andWhere('status', '!=', '')
      .groupBy('status')
      .count('* as count');

    // Get sheet statistics
    const sheetStats = await db('sheets')
      .select('status')
      .groupBy('status')
      .count('* as count');

    // Get per-team-assignment progress. team_sheets.status is the field
    // teams actually move through (assigned -> in_progress -> completed) as
    // they patch, unlike sheets.status which is set once at upload/distribute
    // time and never transitions afterwards.
    const teamSheetStats = await db('team_sheets')
      .select('status')
      .groupBy('status')
      .count('* as count');

    // Calculate totals
    const totalVendors = vendorStats.length;
    const totalProducts = productStats.length;
    const totalEntries = await db('sheet_entries').count('* as count').first();
    const totalSheets = await db('sheets').count('* as count').first();

    // Top Vendors / Top Products represent vulnerable products on KE, not
    // raw advisory volume - same vulnerable-outstanding population as Risk
    // Overview and Advisories by Team (see vulnerableOutstandingBaseQuery).
    const topVendors = await vulnerableOutstandingBaseQuery()
      .whereNotNull('sheet_entries.oem_vendor')
      .andWhere('sheet_entries.oem_vendor', '!=', '')
      .select('sheet_entries.oem_vendor')
      .count('* as count')
      .groupBy('sheet_entries.oem_vendor')
      .orderBy('count', 'desc')
      .limit(10);

    const topProducts = await vulnerableOutstandingBaseQuery()
      .whereNotNull('sheet_entries.product_name')
      .andWhere('sheet_entries.product_name', '!=', '')
      .select('sheet_entries.product_name')
      .count('* as count')
      .groupBy('sheet_entries.product_name')
      .orderBy('count', 'desc')
      .limit(10);

    res.json({
      summary: {
        totalVendors,
        totalProducts,
        totalEntries: parseInt(totalEntries.count),
        totalSheets: parseInt(totalSheets.count)
      },
      vendors: {
        total: totalVendors,
        top: topVendors.map(v => ({
          name: v.oem_vendor,
          entries: parseInt(v.count)
        }))
      },
      products: {
        total: totalProducts,
        top: topProducts.map(p => ({
          name: p.product_name,
          entries: parseInt(p.count)
        }))
      },
      risks: riskStats.map(r => ({
        level: r.risk_level,
        count: parseInt(r.count)
      })),
      statuses: statusStats.map(s => ({
        status: s.status,
        count: parseInt(s.count)
      })),
      sheets: sheetStats.map(s => ({
        status: s.status,
        count: parseInt(s.count)
      })),
      teamSheetProgress: teamSheetStats.map(s => ({
        status: s.status,
        count: parseInt(s.count)
      }))
    });

  } catch (error) {
    console.error('Error fetching dashboard stats:', error);
    res.status(500).json({ 
      error: 'Failed to fetch dashboard statistics',
      details: error.message 
    });
  }
});

// Risk breakdown for vulnerable products on KE that are still outstanding.
// Every team distributed a sheet gets the full sheet (see
// SheetService.getTeamSheetData), so a product owned by two teams (e.g.
// Transmission and Distribution) is counted twice here - once per team's
// copy - until each team's copy is both deployed_in_ke=Yes and Completed.
router.get('/risk-overview', requireAuth, requireRole(['admin']), async (req, res) => {
  try {
    const rows = await vulnerableOutstandingBaseQuery()
      .select('sheet_entries.risk_level')
      .count('* as count')
      .groupBy('sheet_entries.risk_level');

    res.json(rows.map(r => ({ level: r.risk_level, count: parseInt(r.count) })));
  } catch (error) {
    console.error('Error fetching risk overview:', error);
    res.status(500).json({ error: 'Failed to fetch risk overview', details: error.message });
  }
});

// Count of still-outstanding vulnerable-on-KE advisories per team, for the
// "Advisories by Team" chart. Same base population as risk-overview, so a
// team's bar drops as it patches (marks Completed) its confirmed-vulnerable
// entries.
router.get('/advisories-by-team', requireAuth, requireRole(['admin']), async (req, res) => {
  try {
    const rows = await vulnerableOutstandingBaseQuery()
      .join('teams', 'teams.id', 'team_sheets.team_id')
      .select('teams.id as team_id', 'teams.name as team_name')
      .count('* as count')
      .groupBy('teams.id', 'teams.name')
      .orderBy('count', 'desc');

    res.json(rows.map(r => ({ teamId: r.team_id, teamName: r.team_name, count: parseInt(r.count) })));
  } catch (error) {
    console.error('Error fetching advisories by team:', error);
    res.status(500).json({ error: 'Failed to fetch advisories by team', details: error.message });
  }
});

// Get vendor details with products
router.get('/vendors/:vendorName', requireAuth, requireRole(['admin']), async (req, res) => {
  try {
    const { vendorName } = req.params;
    
    const vendorEntries = await db('sheet_entries')
      .select('product_name', 'risk_level', 'status', 'cve')
      .where('oem_vendor', vendorName)
      .whereNotNull('product_name')
      .andWhere('product_name', '!=', '');

    const products = {};
    vendorEntries.forEach(entry => {
      if (!products[entry.product_name]) {
        products[entry.product_name] = {
          name: entry.product_name,
          entries: 0,
          risks: {},
          statuses: {}
        };
      }
      
      products[entry.product_name].entries++;
      
      if (entry.risk_level) {
        products[entry.product_name].risks[entry.risk_level] = 
          (products[entry.product_name].risks[entry.risk_level] || 0) + 1;
      }
      
      if (entry.status) {
        products[entry.product_name].statuses[entry.status] = 
          (products[entry.product_name].statuses[entry.status] || 0) + 1;
      }
    });

    res.json({
      vendor: vendorName,
      totalEntries: vendorEntries.length,
      products: Object.values(products)
    });

  } catch (error) {
    console.error('Error fetching vendor details:', error);
    res.status(500).json({ 
      error: 'Failed to fetch vendor details',
      details: error.message 
    });
  }
});

module.exports = router;
