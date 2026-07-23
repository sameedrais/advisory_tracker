const express = require('express');
const router = express.Router();
const db = require('../config/db');
const { requireAuth, requireRole } = require('../middlewares/auth');

// Most recent team response per original sheet_entries row, so dashboard
// aggregates reflect the latest patching status a team has submitted
// instead of the frozen import-time value on sheet_entries itself.
function latestResponseStatusSubquery() {
  return db('sheet_responses')
    .distinctOn('original_entry_id')
    .select('original_entry_id', 'current_status')
    .whereNotNull('original_entry_id')
    .orderBy('original_entry_id', 'asc')
    .orderBy('updated_at', 'desc');
}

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

    // Get top vendors by entry count
    const topVendors = vendorStats
      .sort((a, b) => parseInt(b.count) - parseInt(a.count))
      .slice(0, 10);

    // Get top products by entry count
    const topProducts = productStats
      .sort((a, b) => parseInt(b.count) - parseInt(a.count))
      .slice(0, 10);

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

// Risk breakdown restricted to advisories whose product is actually owned
// by some team (i.e. products the company has confirmed it uses), instead
// of every advisory in the raw CISA feed regardless of relevance. Entries a
// team has already marked "Completed" are excluded, so this chart shrinks
// as patching progresses. A product owned by two teams (e.g. Transmission
// and Distribution) has one sheet_entries row per team, so it is naturally
// counted twice here until both teams' copies are completed.
router.get('/risk-overview', requireAuth, requireRole(['admin']), async (req, res) => {
  try {
    const rows = await db('sheet_entries')
      .join('team_products', 'sheet_entries.product_id', 'team_products.product_id')
      .leftJoin(latestResponseStatusSubquery().as('latest_response'), 'latest_response.original_entry_id', 'sheet_entries.id')
      .whereNotNull('sheet_entries.risk_level')
      .andWhere('sheet_entries.risk_level', '!=', '')
      .whereRaw(NOT_COMPLETED_CLAUSE)
      .countDistinct('sheet_entries.id as count')
      .select('sheet_entries.risk_level')
      .groupBy('sheet_entries.risk_level');

    res.json(rows.map(r => ({ level: r.risk_level, count: parseInt(r.count) })));
  } catch (error) {
    console.error('Error fetching risk overview:', error);
    res.status(500).json({ error: 'Failed to fetch risk overview', details: error.message });
  }
});

// Count of still-outstanding company-relevant advisories per team, for the
// "Advisories by Team" chart. Same team_products join and completion filter
// as risk-overview, so a team's bar drops as it completes patching.
router.get('/advisories-by-team', requireAuth, requireRole(['admin']), async (req, res) => {
  try {
    const rows = await db('sheet_entries')
      .join('team_products', 'sheet_entries.product_id', 'team_products.product_id')
      .join('teams', 'team_products.team_id', 'teams.id')
      .leftJoin(latestResponseStatusSubquery().as('latest_response'), 'latest_response.original_entry_id', 'sheet_entries.id')
      .whereRaw(NOT_COMPLETED_CLAUSE)
      .countDistinct('sheet_entries.id as count')
      .select('teams.id as team_id', 'teams.name as team_name')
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
