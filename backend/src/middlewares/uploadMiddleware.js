const multer = require('multer');
const path = require('path');
const fs = require('fs');

// Create uploads directory if it doesn't exist
const uploadsDir = path.join(__dirname, '../../uploads');
if (!fs.existsSync(uploadsDir)) {
  fs.mkdirSync(uploadsDir, { recursive: true });
}

// Configure multer for file uploads
const storage = multer.diskStorage({
  destination: function (req, file, cb) {
    // month_year comes straight from the client's multipart form body and
    // was previously used unsanitized in path.join() below - a value like
    // '../../../../somewhere' let a request create/write files outside
    // uploads/ entirely (CWE-22 path traversal). The only values this
    // feature ever legitimately produces are strict YYYY-MM; anything else
    // falls back to the current month instead of being trusted verbatim.
    const requestedMonthYear = req.body.month_year;
    const monthYear = /^\d{4}-\d{2}$/.test(requestedMonthYear)
      ? requestedMonthYear
      : new Date().toISOString().slice(0, 7);
    const monthDir = path.join(uploadsDir, monthYear);

    if (!fs.existsSync(monthDir)) {
      fs.mkdirSync(monthDir, { recursive: true });
    }

    cb(null, monthDir);
  },
  filename: function (req, file, cb) {
    // Generate unique filename with timestamp
    const timestamp = Date.now();
    const originalName = file.originalname.replace(/[^a-zA-Z0-9.-]/g, '_');
    const filename = `${timestamp}_${originalName}`;
    cb(null, filename);
  }
});

// File filter for Excel and CSV files. Previously this accepted a file if
// EITHER the (client-controlled, trivially spoofable) mimetype OR the
// extension looked right - so a file named "payload.exe" with a forged
// `Content-Type: text/csv` header passed straight through. Requiring the
// extension unconditionally means the stored/parsed file must at least be
// named like a spreadsheet; it's still not content-based validation, but it
// closes the "any extension + spoofed header" bypass.
const fileFilter = (req, file, cb) => {
  const allowedExtensions = ['.xlsx', '.xls', '.csv'];
  const fileExtension = path.extname(file.originalname).toLowerCase();

  if (!allowedExtensions.includes(fileExtension)) {
    return cb(new Error('Invalid file type. Only Excel (.xlsx, .xls) and CSV files are allowed.'), false);
  }

  cb(null, true);
};

// Configure upload middleware
const upload = multer({
  storage: storage,
  fileFilter: fileFilter,
  limits: {
    fileSize: parseInt(process.env.MAX_FILE_SIZE) || 10 * 1024 * 1024 // 10MB default
  }
});

// Middleware for single file upload
const uploadSingle = upload.single('sheet_file');

// Enhanced upload middleware with error handling
const uploadMiddleware = (req, res, next) => {
  uploadSingle(req, res, function (err) {
    if (err instanceof multer.MulterError) {
      if (err.code === 'LIMIT_FILE_SIZE') {
        return res.status(400).json({ 
          error: 'File too large. Maximum size is 10MB.' 
        });
      }
      return res.status(400).json({ 
        error: `Upload error: ${err.message}` 
      });
    } else if (err) {
      return res.status(400).json({ 
        error: err.message 
      });
    }
    
    // Check if file was uploaded
    if (!req.file) {
      return res.status(400).json({ 
        error: 'No file uploaded. Please select a file.' 
      });
    }
    
    // Add file info to request for easy access
    req.fileInfo = {
      originalName: req.file.originalname,
      filename: req.file.filename,
      path: req.file.path,
      size: req.file.size,
      mimetype: req.file.mimetype,
      extension: path.extname(req.file.originalname).toLowerCase()
    };
    
    next();
  });
};

module.exports = {
  uploadMiddleware,
  uploadsDir
};
