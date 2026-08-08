const ReportingService = require('../services/ReportingService');

const reportController = {
  async getMonthlyReport(req, res) {
    try {
      const { month } = req.query; // Format: YYYY-MM
      const report = await ReportingService.generateMonthlyActiveEntriesReport(month, req.user.id);
      res.json({ success: true, message: 'Monthly report generated successfully', data: report });
    } catch (error) {
      console.error('Error generating monthly report:', error);
      res.status(500).json({ success: false, message: 'Failed to generate monthly report', error: error.message });
    }
  },

  async getPatchingProgress(req, res) {
    try {
      const summary = await ReportingService.getPatchingProgressSummary();
      res.json({ success: true, message: 'Patching progress summary retrieved successfully', data: summary });
    } catch (error) {
      console.error('Error getting patching progress:', error);
      res.status(500).json({ success: false, message: 'Failed to get patching progress summary', error: error.message });
    }
  },

  async getTeamPerformance(req, res) {
    try {
      const summary = await ReportingService.getTeamPerformanceSummary();
      res.json({ success: true, message: 'Team performance summary retrieved successfully', data: summary });
    } catch (error) {
      console.error('Error getting team performance:', error);
      res.status(500).json({ success: false, message: 'Failed to get team performance summary', error: error.message });
    }
  },

  async getDashboardStats(req, res) {
    try {
      const [patchingProgress, teamPerformance] = await Promise.all([
        ReportingService.getPatchingProgressSummary(),
        ReportingService.getTeamPerformanceSummary()
      ]);

      res.json({
        success: true,
        message: 'Dashboard statistics retrieved successfully',
        data: {
          patching_summary: patchingProgress,
          team_performance: teamPerformance,
          last_updated: new Date()
        }
      });
    } catch (error) {
      console.error('Error getting dashboard stats:', error);
      res.status(500).json({ success: false, message: 'Failed to get dashboard statistics', error: error.message });
    }
  }
};

module.exports = reportController;
