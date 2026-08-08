const db = require('../config/db');
const SheetResponseService = require('../services/SheetResponseService');
const SheetService = require('../services/SheetService');
const { validateResponsePayload } = require('../validators/sheetResponseValidator');

/** Loads the requesting user's own row plus team name; used by handlers that need user.team_name for notifications. */
async function loadUserWithTeam(userId) {
  return db('users')
    .leftJoin('teams', 'users.team_id', 'teams.id')
    .where('users.id', userId)
    .select('users.*', 'teams.name as team_name')
    .first();
}

const teamResponseController = {
  async getSheetEntries(req, res) {
    try {
      const { sheetId } = req.params;
      const user = await db('users').where('id', req.user.id).first();
      if (!user || !user.team_id) {
        return res.status(400).json({ error: 'User is not assigned to a team' });
      }

      const responses = await db('sheet_responses')
        .join('team_sheets', 'sheet_responses.team_sheet_id', 'team_sheets.id')
        .where('team_sheets.sheet_id', sheetId)
        .where('team_sheets.team_id', user.team_id)
        .select('sheet_responses.*')
        .orderBy('sheet_responses.created_at', 'desc');

      const formattedResponses = responses.map(response => ({
        id: response.id,
        sheet_id: response.sheet_id,
        team_id: response.team_id,
        status: response.status,
        comments: response.comments,
        completion_notes: response.completion_notes,
        patch_applied_date: response.patch_applied_date,
        estimated_completion_date: response.estimated_completion_date,
        updated_at: response.updated_at,
        created_at: response.created_at,
        product_name: response.originalEntry?.product_name,
        vendor_name: response.originalEntry?.vendor_name,
        oem_vendor: response.originalEntry?.oem_vendor,
        cve: response.originalEntry?.cve,
        original_risk_level: response.originalEntry?.risk_level,
        source: response.originalEntry?.source,
        original_sites: response.originalEntry?.sites,
        sheet_name: response.sheet?.name
      }));

      res.json(formattedResponses);
    } catch (error) {
      console.error('Error fetching team sheet entries:', error);
      res.status(500).json({ error: 'Failed to fetch team sheet entries' });
    }
  },

  async getEditedEntries(req, res) {
    try {
      const { sheetId } = req.params;
      const user = await db('users').where('id', req.user.id).first();
      if (!user || !user.team_id) {
        return res.status(400).json({ error: 'User is not assigned to a team' });
      }

      const teamSheetData = await SheetService.getTeamSheetData(sheetId, user.team_id, true);
      res.json(teamSheetData);
    } catch (error) {
      console.error('Error fetching edited team sheet entries:', error);
      res.status(500).json({ error: 'Failed to fetch edited team sheet entries' });
    }
  },

  async updateStatus(req, res) {
    try {
      const validationError = validateResponsePayload(req.body);
      if (validationError) {
        return res.status(400).json({ error: validationError });
      }
      const updatedResponse = await SheetResponseService.updateResponseStatus(req.ownedResponse, req.body, req.user);
      res.json(updatedResponse);
    } catch (error) {
      console.error('Error updating response status:', error);
      res.status(500).json({ error: 'Failed to update response status' });
    }
  },

  async updateStatusComments(req, res) {
    try {
      const updatedResponse = await SheetResponseService.updateResponseStatusComments(req.ownedResponse, req.body, req.user);
      res.json(updatedResponse);
    } catch (error) {
      console.error('Error updating response status/comments:', error);
      res.status(500).json({ error: 'Failed to update response status/comments' });
    }
  },

  async saveDraft(req, res) {
    try {
      const validationError = validateResponsePayload(req.body);
      if (validationError) {
        return res.status(400).json({ error: validationError });
      }
      const updatedResponse = await SheetResponseService.saveResponseDraft(req.ownedResponse, req.body, req.user);
      res.json(updatedResponse);
    } catch (error) {
      console.error('Error saving draft:', error);
      res.status(500).json({ error: 'Failed to save draft' });
    }
  },

  async completeResponse(req, res) {
    try {
      const user = await loadUserWithTeam(req.user.id);
      if (!user || !user.team_id) {
        return res.status(400).json({ error: 'User is not assigned to a team' });
      }
      const response = await SheetResponseService.getOwnedResponse(req.params.responseId, user.team_id);
      if (!response) {
        return res.status(404).json({ error: 'Response not found or access denied' });
      }
      const updatedResponse = await SheetResponseService.completeResponse(response, user, req.body);
      res.json(updatedResponse);
    } catch (error) {
      console.error('Error marking response as completed:', error);
      res.status(500).json({ error: 'Failed to mark response as completed' });
    }
  },

  async completeSheet(req, res) {
    try {
      const { sheetId } = req.params;
      const user = await loadUserWithTeam(req.user.id);
      if (!user || !user.team_id) {
        return res.status(400).json({ error: 'User is not assigned to a team' });
      }

      await SheetResponseService.completeTeamSheetBulk(sheetId, user, req.body.completion_notes);

      res.json({
        success: true,
        message: `All entries for sheet marked as completed by team ${user.team_name}`
      });
    } catch (error) {
      console.error('Error completing team sheet:', error);
      res.status(500).json({ error: error.message || 'Failed to complete team sheet' });
    }
  },

  async unlockTeamSheet(req, res) {
    try {
      const { sheetId, teamId } = req.params;
      const { reason = 'Admin decision' } = req.body;

      const result = await SheetResponseService.unlockTeamSheet(sheetId, teamId, reason, req.user);
      if (result.error === 'not_found') {
        return res.status(404).json({ error: 'Team sheet assignment not found' });
      }
      if (result.error === 'not_completed') {
        return res.status(400).json({ error: 'Can only unlock completed sheets' });
      }

      res.json({
        message: 'Sheet unlocked successfully',
        team_sheet_id: result.teamSheet.id,
        team_name: result.teamSheet.team_name,
        new_status: 'in_progress',
        unlocked_by: req.user.username,
        unlock_reason: reason
      });
    } catch (error) {
      console.error('Error unlocking team sheet:', error);
      res.status(500).json({ error: 'Failed to unlock team sheet' });
    }
  },

  async getMySheets(req, res) {
    try {
      const user = await db('users').where('id', req.user.id).first();
      if (!user || !user.team_id) {
        return res.status(400).json({ error: 'User is not assigned to a team' });
      }
      const sheetsWithProgress = await SheetResponseService.getMySheets(user.team_id);
      res.json(sheetsWithProgress);
    } catch (error) {
      console.error('Error fetching team sheets:', error);
      res.status(500).json({ error: 'Failed to fetch team sheets' });
    }
  },

  async getProgress(req, res) {
    try {
      const teamProgress = await SheetResponseService.getTeamProgress(req.params.teamId);
      res.json(teamProgress);
    } catch (error) {
      console.error('Error fetching team progress:', error);
      res.status(500).json({ error: 'Failed to fetch team progress' });
    }
  }
};

module.exports = teamResponseController;
