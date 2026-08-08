// Typed errors the central error handler (app.js) maps to HTTP status codes,
// replacing the ad-hoc `error.message === 'X not found' ? 404 : 500` string
// matching that used to be copy-pasted across a dozen controllers.
class AppError extends Error {
  constructor(message, statusCode) {
    super(message);
    this.statusCode = statusCode;
  }
}

class NotFoundError extends AppError {
  constructor(message = 'Not found') {
    super(message, 404);
  }
}

class ForbiddenError extends AppError {
  constructor(message = 'Access denied') {
    super(message, 403);
  }
}

class ValidationError extends AppError {
  constructor(message = 'Invalid request') {
    super(message, 400);
  }
}

class ConflictError extends AppError {
  constructor(message = 'Conflict') {
    super(message, 409);
  }
}

module.exports = { AppError, NotFoundError, ForbiddenError, ValidationError, ConflictError };
