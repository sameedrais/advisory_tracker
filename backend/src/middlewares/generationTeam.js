const db = require('../config/db');

// Restricts /api/generation/* to members of the Generation team - the whole
// router deals with claiming/patching individual entries assigned to a
// specific operational team, and isn't meaningful for anyone else.
async function checkGenerationTeam(req, res, next) {
  try {
    const user = await db('users')
      .join('teams', 'users.team_id', 'teams.id')
      .select('teams.name as team_name')
      .where('users.id', req.user.id)
      .first();

    if (!user || !user.team_name.toLowerCase().includes('generation')) {
      return res.status(403).json({
        error: 'Access denied. This endpoint is only available to generation team members.'
      });
    }

    req.userTeam = user.team_name;
    next();
  } catch (error) {
    console.error('Error checking generation team access:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
}

module.exports = { checkGenerationTeam };
