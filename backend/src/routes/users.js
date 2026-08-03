const express = require('express');
const router = express.Router();
const userController = require('../controllers/userController');
const { auth, requirePermission, requireOwnershipOrAdmin } = require('../middlewares/auth');
const { authLimiter } = require('../middlewares/rateLimit');

// Public routes - rate limited, since this is the actual credential
// brute-force target and previously had no attempt limit at all.
router.post('/login', authLimiter, userController.login);

// Protected routes - require authentication
router.use(auth);

// User profile routes (self-access)
router.get('/profile', userController.getProfile);
router.put('/profile', userController.updateProfile);

// Admin-only user management routes
router.get('/', requirePermission('manage_users'), userController.getAllUsers);
router.post('/', requirePermission('manage_users'), userController.createUser);

// User-specific routes (self or admin access)
router.get('/:id', requireOwnershipOrAdmin(), userController.getUserById);
router.put('/:id', requireOwnershipOrAdmin(), userController.updateUser);
router.delete('/:id', requirePermission('manage_users'), userController.deleteUser);

// Admin-only status management
router.patch('/:id/status', requirePermission('manage_users'), userController.changeUserStatus);

// Permission checking
router.get('/:id/permissions', requireOwnershipOrAdmin(), userController.getUserPermissions);

module.exports = router;
