const path = require('path');
// Resolve .env relative to this file, not process.cwd(). A bare
// dotenv.config() only finds backend/.env when the process happens to be
// started from the backend/ directory - launched from the repo root, or from
// a systemd unit with a different WorkingDirectory (how this runs on the RHEL
// 9 box), it would silently load nothing and every setting would fall back to
// its default: wrong DB credentials, and email links pointing at localhost.
require('dotenv').config({ path: path.join(__dirname, '../.env') });

const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const morgan = require('morgan');

const { apiLimiter } = require('./middlewares/rateLimit');

// Import routes
const userRoutes = require('./routes/users');
const userManagementRoutes = require('./routes/userManagement');
const adminRoutes = require('./routes/admin');
const roleRoutes = require('./routes/roles');
const permissionRoutes = require('./routes/permissions');
const teamRoutes = require('./routes/teams');
const sheetRoutes = require('./routes/sheets');
const sheetEntryRoutes = require('./routes/sheetEntries');

const productRoutes = require('./routes/products');
const vendorRoutes = require('./routes/vendors');
const notificationRoutes = require('./routes/notifications');
const passwordRoutes = require('./routes/password');
const generationRoutes = require('./routes/generation');
const reportsRoutes = require('./routes/reports');
const teamResponseRoutes = require('./routes/team-responses');
const dashboardRoutes = require('./routes/dashboard');
const { router: sseRoutes } = require('./routes/sse');
const customAdvisoryRoutes = require('./routes/customAdvisories');

const app = express();

// Middleware
app.use(helmet());
// `credentials: true` allows cookie/HTTP-auth to ride along on cross-origin
// requests from the configured origin - this app authenticates purely via a
// Bearer token the frontend attaches itself (no cookies/req.cookies
// anywhere in this codebase, confirmed), so credentialed CORS is unused and
// only adds attack surface (e.g. if a cookie-based flow is ever added later
// without revisiting this).
app.use(cors({
  origin: process.env.FRONTEND_URL || 'http://localhost:3001'
}));
app.use(morgan('combined'));
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true }));

// General-purpose rate limit across the whole API as defense-in-depth
// against scripted abuse/DoS; the stricter authLimiter below layers on top
// of this specifically for login, which is the actual brute-force target.
app.use('/api', apiLimiter);

// Routes
app.use('/api/users', userRoutes);
app.use('/api/admin/users', userManagementRoutes);
app.use('/api/admin', adminRoutes);
app.use('/api/roles', roleRoutes);
app.use('/api/permissions', permissionRoutes);
app.use('/api/teams', teamRoutes);
app.use('/api/sheets', sheetRoutes);
app.use('/api/sheet-entries', sheetEntryRoutes);

app.use('/api/products', productRoutes);
app.use('/api/vendors', vendorRoutes);
app.use('/api/team-responses', teamResponseRoutes);
app.use('/api/notifications', notificationRoutes);
app.use('/api/password', passwordRoutes);
app.use('/api/generation', generationRoutes);
app.use('/api/reports', reportsRoutes);
app.use('/api/dashboard', dashboardRoutes);
app.use('/api/sse', sseRoutes);
app.use('/api/custom-advisories', customAdvisoryRoutes);

// Health check endpoint
app.get('/health', (req, res) => {
  res.status(200).json({ status: 'OK', message: 'Advisory Tracker API is running' });
});

// 404 handler
app.use('*', (req, res) => {
  res.status(404).json({ error: 'Route not found' });
});

// Error handling middleware
app.use((error, req, res, next) => {
  console.error(error.stack);

  // A malformed JSON body is a client error, not a server fault. body-parser
  // raises a SyntaxError with `status`/`body` set; previously it fell through
  // to the generic 500 below, so monitoring could not tell a bad request from
  // a broken server.
  if (error instanceof SyntaxError && error.status === 400 && 'body' in error) {
    return res.status(400).json({ error: 'Malformed JSON in request body' });
  }

  // Typed errors (utils/errors.js) thrown from a handler wrapped in
  // utils/asyncHandler carry their own status code, so newer code can throw
  // `new NotFoundError(...)` instead of hand-matching error.message strings.
  if (typeof error.statusCode === 'number') {
    return res.status(error.statusCode).json({ error: error.message });
  }

  res.status(500).json({ error: 'Something went wrong!' });
});

module.exports = app;
