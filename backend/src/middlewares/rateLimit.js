const rateLimit = require('express-rate-limit');

// No rate limiting existed anywhere in this app - /api/users/login accepted
// unlimited attempts per IP, making online credential brute-forcing/guessing
// (OWASP API4:2019 - Lack of Resources & Rate Limiting) trivial. This is
// deliberately strict since a legitimate user only fails login a handful of
// times before giving up/using password reset.
const authLimiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 20,
  standardHeaders: true,
  legacyHeaders: false,
  message: { error: 'Too many attempts. Please try again later.' }
});

// A generous general-purpose limiter as defense-in-depth against scripted
// abuse/DoS across the rest of the API, loose enough to not interfere with
// normal usage (dashboard polling, SSE reconnects, etc).
const apiLimiter = rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 1000,
  standardHeaders: true,
  legacyHeaders: false,
  message: { error: 'Too many requests. Please slow down.' }
});

module.exports = { authLimiter, apiLimiter };
