const express = require('express');
const router = express.Router();
const { auth } = require('../middlewares/auth');
const { checkGenerationTeam } = require('../middlewares/generationTeam');
const generationController = require('../controllers/generationController');

router.get('/entries', auth, checkGenerationTeam, generationController.getEntries);
router.post('/entries/:entryId/claim', auth, checkGenerationTeam, generationController.claimEntry);
router.post('/entries/:entryId/release', auth, checkGenerationTeam, generationController.releaseEntry);
router.put('/entries/:entryId/progress', auth, checkGenerationTeam, generationController.updateProgress);
router.post('/entries/:entryId/mark-patched', auth, checkGenerationTeam, generationController.markPatched);
router.get('/vulnerabilities/:vulnerabilityId/group', auth, checkGenerationTeam, generationController.getVulnerabilityGroup);

module.exports = router;
