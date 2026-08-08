const express = require('express');
const router = express.Router();
const { requireAuth, requireRole, requirePermission } = require('../middlewares/auth');
const userManagementController = require('../controllers/userManagementController');

router.get('/', requireAuth, requireRole(['admin', 'manager']), userManagementController.getAllUsers);
router.post('/', requireAuth, requirePermission('create_users'), userManagementController.createUser);
router.put('/:id', requireAuth, requirePermission('edit_users'), userManagementController.updateUser);
router.delete('/:id', requireAuth, requireRole(['admin']), userManagementController.deleteUser);
router.patch('/:id/status', requireAuth, requirePermission('edit_users'), userManagementController.updateUserStatus);
router.get('/:id/permissions', requireAuth, requireRole(['admin', 'manager']), userManagementController.getUserPermissions);
router.get('/roles', requireAuth, requireRole(['admin', 'manager']), userManagementController.getRoles);
router.get('/permissions', requireAuth, requireRole(['admin', 'manager']), userManagementController.getPermissions);
router.get('/teams', requireAuth, requireRole(['admin', 'manager']), userManagementController.getTeams);

module.exports = router;
