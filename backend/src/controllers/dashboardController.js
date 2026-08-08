const DashboardService = require('../services/DashboardService');

const dashboardController = {
  async getStats(req, res) {
    try {
      const stats = await DashboardService.getStats();
      res.json(stats);
    } catch (error) {
      console.error('Error fetching dashboard stats:', error);
      res.status(500).json({ error: 'Failed to fetch dashboard statistics', details: error.message });
    }
  },

  async getRiskOverview(req, res) {
    try {
      const overview = await DashboardService.getRiskOverview();
      res.json(overview);
    } catch (error) {
      console.error('Error fetching risk overview:', error);
      res.status(500).json({ error: 'Failed to fetch risk overview', details: error.message });
    }
  },

  async getAdvisoriesByTeam(req, res) {
    try {
      const rows = await DashboardService.getAdvisoriesByTeam();
      res.json(rows);
    } catch (error) {
      console.error('Error fetching advisories by team:', error);
      res.status(500).json({ error: 'Failed to fetch advisories by team', details: error.message });
    }
  },

  async getVendorDetails(req, res) {
    try {
      const details = await DashboardService.getVendorDetails(req.params.vendorName);
      res.json(details);
    } catch (error) {
      console.error('Error fetching vendor details:', error);
      res.status(500).json({ error: 'Failed to fetch vendor details', details: error.message });
    }
  }
};

module.exports = dashboardController;
