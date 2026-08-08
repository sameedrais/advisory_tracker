const db = require('../config/db');

/**
 * Restrict a merged entry list to the caller's own team. Admins see
 * everything; everyone else sees only their own team's rows. Every row
 * passed in must already carry a `team_id` field.
 */
function scopeEntriesToTeam(entries, user) {
  if (!Array.isArray(entries) || user.role === 'admin') {
    return entries;
  }
  if (!user.team_id) {
    return [];
  }
  return entries.filter(entry => Number(entry.team_id) === Number(user.team_id));
}

/**
 * True if the user may access the given sheet: admin, or their team was
 * distributed the sheet (has a team_sheets row for it).
 */
async function userOwnsSheet(user, sheetId) {
  if (user.role === 'admin') return true;
  if (!user.team_id) return false;
  const assignment = await db('team_sheets')
    .where('sheet_id', sheetId)
    .where('team_id', user.team_id)
    .first();
  return !!assignment;
}

/**
 * Middleware: 403 unless the user is admin or their team owns the sheet
 * named by req.params[paramName]. Use this where the sheetId travels
 * directly in the URL (e.g. GET /sheet/:sheetId). Where the sheetId is only
 * known after fetching another entity first (e.g. PUT /:id on an entry),
 * call userOwnsSheet directly instead once that entity is loaded.
 */
function requireTeamSheetAccess(paramName = 'sheetId') {
  return async (req, res, next) => {
    const owns = await userOwnsSheet(req.user, req.params[paramName]);
    if (!owns) {
      return res.status(403).json({
        message: 'Access denied. This sheet is not assigned to your team.'
      });
    }
    next();
  };
}

/**
 * Middleware: 403 unless the user is admin or their own team's name
 * matches req.params[paramName] (case-insensitive). req.user only ever
 * carries team_id, never a team name, so this resolves the name via a DB
 * lookup rather than comparing against a field that doesn't exist on req.user.
 */
function requireOwnTeamName(paramName = 'teamName') {
  return async (req, res, next) => {
    if (req.user.role === 'admin') return next();
    const requestedName = req.params[paramName];
    const userTeam = req.user.team_id
      ? await db('teams').where('id', req.user.team_id).first()
      : null;
    if (!userTeam || userTeam.name.toLowerCase() !== String(requestedName).toLowerCase()) {
      return res.status(403).json({ error: 'You can only view entries for your own team' });
    }
    next();
  };
}

/**
 * Middleware: fetches the sheet_responses row named by
 * req.params[paramName], 404s if it doesn't exist or doesn't belong to the
 * caller's team, and attaches it to req.ownedResponse. Replaces four
 * hand-rolled copies of the same sheet_responses <-> team_sheets ownership
 * join that used to live inline across routes/team-responses.js.
 */
function loadOwnedResponse(paramName = 'responseId') {
  return async (req, res, next) => {
    const teamId = req.user.team_id;
    if (!teamId) {
      return res.status(400).json({ error: 'User is not assigned to a team' });
    }
    const responseId = req.params[paramName];
    const response = await db('sheet_responses')
      .join('team_sheets', 'sheet_responses.team_sheet_id', 'team_sheets.id')
      .where('sheet_responses.id', responseId)
      .andWhere('team_sheets.team_id', teamId)
      .select('sheet_responses.*', 'team_sheets.sheet_id')
      .first();

    if (!response) {
      return res.status(404).json({ error: 'Response not found or access denied' });
    }
    req.ownedResponse = response;
    next();
  };
}

module.exports = {
  scopeEntriesToTeam,
  userOwnsSheet,
  requireTeamSheetAccess,
  requireOwnTeamName,
  loadOwnedResponse
};
