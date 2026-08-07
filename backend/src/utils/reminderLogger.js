const fs = require('fs');
const path = require('path');
const winston = require('winston');
require('winston-daily-rotate-file');

// File-only trail of each admin-triggered reminder-email run: who ran it,
// what was found, who got emailed. No DB table, no API/UI exposure -
// same shape/intent as utils/auditLogger.js.
const LOG_DIR = process.env.AUDIT_LOG_DIR || path.join(__dirname, '../../logs');
fs.mkdirSync(LOG_DIR, { recursive: true });

const logger = winston.createLogger({
  level: 'info',
  format: winston.format.json(),
  transports: [
    new winston.transports.DailyRotateFile({
      dirname: LOG_DIR,
      filename: 'reminder-batch-%DATE%.log',
      datePattern: 'YYYY-MM-DD',
      zippedArchive: true,
      maxSize: '20m'
    })
  ]
});

/**
 * Appends one log line for a reminder-email run. Never throws: a logging
 * failure must not break the request it's logging.
 */
function logReminderRun({ triggeredBy, summary, failures }) {
  try {
    logger.info('reminder_batch_run', {
      timestamp: new Date().toISOString(),
      triggered_by: triggeredBy ? { id: triggeredBy.id, username: triggeredBy.username, email: triggeredBy.email } : null,
      summary,
      failures
    });
  } catch (err) {
    console.error('Failed to write reminder batch log entry:', err);
  }
}

module.exports = { logReminderRun };
