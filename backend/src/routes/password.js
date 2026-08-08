const express = require('express');
const router = express.Router();
const { requireAuth, requireRole } = require('../middlewares/auth');
const { authLimiter } = require('../middlewares/rateLimit');
const passwordController = require('../controllers/passwordController');

// @route PUT /api/password/change - self-service password change
router.put('/change', authLimiter, requireAuth, passwordController.changeOwnPassword);

// @route PUT /api/password/reset/:userId - admin resets a user's password to the default
router.put('/reset/:userId', requireAuth, requireRole(['admin']), passwordController.resetUserPassword);

// @route PUT /api/password/admin-change - admin changes their own password
router.put('/admin-change', requireAuth, requireRole(['admin']), passwordController.changeAdminPassword);

module.exports = router;
