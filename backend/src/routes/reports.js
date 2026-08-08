const express = require('express');
const router = express.Router();
const { auth, requireRole } = require('../middlewares/auth');
const reportController = require('../controllers/reportController');

// Every route here was previously guarded by the same 4 lines of inline
// `if (req.user.role !== 'admin') return res.status(403)...` repeated per
// handler - consolidated into router-level middleware.
router.use(auth, requireRole(['admin']));

router.get('/monthly', reportController.getMonthlyReport);
router.get('/patching-progress', reportController.getPatchingProgress);
router.get('/team-performance', reportController.getTeamPerformance);
router.get('/dashboard-stats', reportController.getDashboardStats);

module.exports = router;
