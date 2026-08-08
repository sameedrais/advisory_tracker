const GenerationService = require('../services/GenerationService');

const generationController = {
  async getEntries(req, res) {
    try {
      const entries = await GenerationService.getEntries(req.user.id, req.query);
      res.json(entries);
    } catch (error) {
      console.error('Error fetching generation entries:', error);
      res.status(500).json({ error: 'Failed to fetch entries' });
    }
  },

  async claimEntry(req, res) {
    try {
      await GenerationService.claimEntry(req.params.entryId, req.user.id);
      res.json({ message: 'Entry claimed successfully', entry_id: req.params.entryId, assigned_to: req.user.id });
    } catch (error) {
      console.error('Error claiming entry:', error);
      res.status(400).json({ error: error.message || 'Failed to claim entry' });
    }
  },

  async releaseEntry(req, res) {
    try {
      await GenerationService.releaseEntry(req.params.entryId, req.user.id);
      res.json({ message: 'Entry released successfully', entry_id: req.params.entryId });
    } catch (error) {
      console.error('Error releasing entry:', error);
      res.status(400).json({ error: error.message || 'Failed to release entry' });
    }
  },

  async updateProgress(req, res) {
    try {
      const updates = await GenerationService.updateProgress(req.params.entryId, req.user.id, req.body);
      if (!updates) {
        return res.status(404).json({ error: 'Entry not found or not claimed by you' });
      }
      res.json({ message: 'Progress updated successfully', entry_id: req.params.entryId, updates });
    } catch (error) {
      console.error('Error updating progress:', error);
      res.status(500).json({ error: 'Failed to update progress' });
    }
  },

  async markPatched(req, res) {
    try {
      await GenerationService.markPatched(req.params.entryId, req.user.id, req.body);
      res.json({ message: 'Entry marked as patched successfully', entry_id: req.params.entryId });
    } catch (error) {
      console.error('Error marking entry as patched:', error);
      res.status(400).json({ error: error.message || 'Failed to mark entry as patched' });
    }
  },

  async getVulnerabilityGroup(req, res) {
    try {
      const group = await GenerationService.getVulnerabilityGroup(req.params.vulnerabilityId);
      if (!group) {
        return res.status(404).json({ error: 'Vulnerability not found' });
      }
      res.json(group);
    } catch (error) {
      console.error('Error fetching vulnerability group:', error);
      res.status(500).json({ error: 'Failed to fetch vulnerability group' });
    }
  }
};

module.exports = generationController;
