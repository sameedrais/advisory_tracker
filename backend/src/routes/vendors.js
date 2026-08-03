const express = require('express');
const router = express.Router();
const vendorController = require('../controllers/vendorController');
const { auth, requirePermission } = require('../middlewares/auth');

// All vendor routes require authentication; only manage_vendors holders (or
// admins) can write. Read access stays open to any authenticated user since
// vendors are shared reference data used while filling out sheets.
router.use(auth);

// General vendor routes
router.get('/', vendorController.getAllVendors);
router.get('/active', vendorController.getActiveVendors);
router.get('/search', vendorController.searchVendors);
router.post('/', requirePermission('manage_vendors'), vendorController.createVendor);

// Specific vendor routes
router.get('/:id', vendorController.getVendorById);
router.put('/:id', requirePermission('manage_vendors'), vendorController.updateVendor);
router.delete('/:id', requirePermission('manage_vendors'), vendorController.deleteVendor);

module.exports = router;
