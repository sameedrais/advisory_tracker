const express = require('express');
const router = express.Router();
const productController = require('../controllers/productController');
const { auth, requirePermission } = require('../middlewares/auth');

// All product routes require authentication; only manage_products holders
// (or admins, who bypass all permission checks - see requirePermission) can
// write. Read access stays open to any authenticated user since products
// are shared reference data used while filling out sheets.
router.use(auth);

// General product routes
router.get('/', productController.getAllProducts);
router.get('/active', productController.getActiveProducts);
router.get('/search', productController.searchProducts);
router.post('/', requirePermission('manage_products'), productController.createProduct);

// Products by category or vendor
router.get('/vendor/:vendorId', productController.getProductsByVendorId);
router.get('/category/:category', productController.getProductsByCategory);

// Specific product routes
router.get('/:id', productController.getProductById);
router.put('/:id', requirePermission('manage_products'), productController.updateProduct);
router.delete('/:id', requirePermission('manage_products'), productController.deleteProduct);

module.exports = router;
