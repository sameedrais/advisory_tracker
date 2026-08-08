const express = require('express');
const router = express.Router();
const { requireAuth, requireRole } = require('../middlewares/auth');
const dashboardController = require('../controllers/dashboardController');

router.get('/stats', requireAuth, requireRole(['admin']), dashboardController.getStats);
router.get('/risk-overview', requireAuth, requireRole(['admin']), dashboardController.getRiskOverview);
router.get('/advisories-by-team', requireAuth, requireRole(['admin']), dashboardController.getAdvisoriesByTeam);
router.get('/vendors/:vendorName', requireAuth, requireRole(['admin']), dashboardController.getVendorDetails);

module.exports = router;
