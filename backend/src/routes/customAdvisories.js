const express = require('express');
const router = express.Router();
const customAdvisoryController = require('../controllers/customAdvisoryController');
const { requireAuth, requireRole } = require('../middlewares/auth');
const multer = require('multer');
const path = require('path');
const fs = require('fs');

// Configure multer for custom advisories
const uploadsDir = path.join(__dirname, '../../uploads/custom-advisories');
if (!fs.existsSync(uploadsDir)) {
  fs.mkdirSync(uploadsDir, { recursive: true });
}

const storage = multer.diskStorage({
  destination: function (req, file, cb) {
    cb(null, uploadsDir);
  },
  filename: function (req, file, cb) {
    const timestamp = Date.now();
    const originalName = file.originalname.replace(/[^a-zA-Z0-9.-]/g, '_');
    cb(null, `${timestamp}_${originalName}`);
  }
});

// Previously had no fileFilter at all - any file type (including
// executables/scripts) could be attached to an advisory and later
// downloaded by any authenticated user via GET /:id/download. Restrict to
// common, non-executable document/attachment types.
const allowedAdvisoryExtensions = [
  '.pdf', '.doc', '.docx', '.xls', '.xlsx', '.csv',
  '.ppt', '.pptx', '.txt', '.png', '.jpg', '.jpeg', '.gif', '.zip'
];

const advisoryFileFilter = (req, file, cb) => {
  const fileExtension = path.extname(file.originalname).toLowerCase();
  if (!allowedAdvisoryExtensions.includes(fileExtension)) {
    return cb(new Error('Invalid file type for an advisory attachment.'), false);
  }
  cb(null, true);
};

const upload = multer({
  storage: storage,
  fileFilter: advisoryFileFilter,
  limits: { fileSize: 50 * 1024 * 1024 } // 50MB limit
});

// Protect all routes with auth
router.use(requireAuth);

// Public (to authenticated users)
router.get('/', customAdvisoryController.getAllAdvisories);
router.get('/:id', customAdvisoryController.getSingleAdvisory);
router.post('/:id/track-view', customAdvisoryController.trackView);
router.get('/:id/download', customAdvisoryController.trackDownloadAndRedirect);

// Admin only routes
router.use(requireRole(['admin']));
router.post('/', upload.single('file'), customAdvisoryController.createAdvisory);
router.put('/:id', upload.single('file'), customAdvisoryController.updateAdvisory);
router.delete('/:id', customAdvisoryController.deleteAdvisory);

module.exports = router;
