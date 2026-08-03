const express = require('express');
const router = express.Router();
const permissionController = require('../controllers/permissionController');
// 'manage_permissions' was never seeded as a real row in the `permissions`
// table (see seeds/001_default_roles_permissions.js), and rbac.js's
// requirePermission has no admin bypass - so importing it here made every
// route in this file, including for admins, permanently return 403. Using
// auth.js's requirePermission (same pattern as roles.js) restores admin
// access via its role === 'admin' bypass, matching every other
// admin-managed resource in this app.
const { auth, requirePermission } = require('../middlewares/auth');

// All permission routes require authentication and manage_permissions permission
router.use(auth);
router.use(requirePermission('manage_permissions'));

// Permission CRUD operations
router.get('/', permissionController.getAllPermissions);
router.get('/category/:category', permissionController.getPermissionsByCategory);
router.get('/:id', permissionController.getPermissionById);
router.post('/', permissionController.createPermission);
router.put('/:id', permissionController.updatePermission);
router.delete('/:id', permissionController.deletePermission);

module.exports = router;
