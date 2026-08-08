// Wraps an async Express handler so a rejected promise reaches the central
// error middleware in app.js instead of crashing the process (Express 4
// does not catch async errors on its own). New handlers can throw
// utils/errors.js instances instead of hand-rolling res.status(...).json(...)
// in every catch block.
function asyncHandler(fn) {
  return (req, res, next) => {
    Promise.resolve(fn(req, res, next)).catch(next);
  };
}

module.exports = asyncHandler;
