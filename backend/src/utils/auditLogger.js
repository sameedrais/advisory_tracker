const fs = require('fs');
const path = require('path');
const winston = require('winston');
require('winston-daily-rotate-file');

// Rotating, disaster-recovery trail of who changed what on the team sheets.
// File-only by design: no DB table, no API/UI exposure of this data.
const LOG_DIR = process.env.AUDIT_LOG_DIR || path.join(__dirname, '../../logs');
fs.mkdirSync(LOG_DIR, { recursive: true });

const logger = winston.createLogger({
  level: 'info',
  format: winston.format.json(),
  transports: [
    new winston.transports.DailyRotateFile({
      dirname: LOG_DIR,
      filename: 'team-sheet-audit-%DATE%.log',
      datePattern: 'YYYY-MM-DD',
      zippedArchive: true,
      maxSize: '20m',
      // No maxFiles: retained indefinitely, kept small via zippedArchive.
    }),
  ],
});

function diffFields(before, after, fields) {
  const changes = {};
  for (const field of fields) {
    if (!(field in after)) continue;
    const from = before ? before[field] ?? null : null;
    const to = after[field] ?? null;
    if (String(from) !== String(to)) {
      changes[field] = { from, to };
    }
  }
  return changes;
}

/**
 * Appends one audit line for a team-sheet write, if anything actually changed.
 * Never throws: a logging failure must not break the request it's logging.
 */
function logSheetChange({ action, user, sheetId, teamId, responseId, entryId, before, after, fields, changes: explicitChanges, extra }) {
  try {
    const changes = explicitChanges || (before && after && fields ? diffFields(before, after, fields) : {});
    if (Object.keys(changes).length === 0) return;

    logger.info('team_sheet_change', {
      timestamp: new Date().toISOString(),
      action,
      user: user ? { id: user.id, username: user.username, email: user.email, role: user.role, team_id: user.team_id } : null,
      sheet_id: sheetId ?? null,
      team_id: teamId ?? null,
      response_id: responseId ?? null,
      entry_id: entryId ?? null,
      changes,
      ...extra,
    });
  } catch (err) {
    console.error('Failed to write audit log entry:', err);
  }
}

module.exports = { logSheetChange };
