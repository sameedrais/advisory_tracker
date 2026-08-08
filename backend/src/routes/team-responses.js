const express = require('express');
const router = express.Router();
const { auth, requireAdmin } = require('../middlewares/auth');
const { loadOwnedResponse } = require('../middlewares/teamScope');
const teamResponseController = require('../controllers/teamResponseController');

// Get team's assigned sheet entries
router.get('/sheets/:sheetId/entries', auth, teamResponseController.getSheetEntries);

// Get team sheet data with only edited entries
router.get('/sheets/:sheetId/edited-entries', auth, teamResponseController.getEditedEntries);

// Update team entry status and comments (full field set)
router.put('/responses/:responseId/status', auth, loadOwnedResponse('responseId'), teamResponseController.updateStatus);

// Update status/comments/implementation date only - works even after submission
router.put('/responses/:responseId/status-comments', auth, loadOwnedResponse('responseId'), teamResponseController.updateStatusComments);

// Save draft - accepts all form fields
router.put('/responses/:responseId/draft', auth, loadOwnedResponse('responseId'), teamResponseController.saveDraft);

// Mark team entry as completed
router.put('/responses/:responseId/complete', auth, teamResponseController.completeResponse);

// Mark entire team sheet as completed
router.put('/sheets/:sheetId/complete', auth, teamResponseController.completeSheet);

// Admin: unlock a completed team sheet back to in_progress
router.put('/admin/sheets/:sheetId/teams/:teamId/unlock', auth, requireAdmin, teamResponseController.unlockTeamSheet);

// Get team's assigned sheets
router.get('/my-sheets', auth, teamResponseController.getMySheets);

// Get team progress summary (admin only)
router.get('/progress/:teamId?', auth, requireAdmin, teamResponseController.getProgress);

module.exports = router;
