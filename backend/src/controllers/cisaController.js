const CISAService = require('../services/CISAService');

const cisaController = {
  // Generate and download a CISA advisory Excel report for a given month/year
  async generateReport(req, res) {
    try {
      const { month, year } = req.body;

      if (!month || !year) {
        return res.status(400).json({ error: 'Month and year are required' });
      }
      if (month < 1 || month > 12) {
        return res.status(400).json({ error: 'Month must be between 1 and 12' });
      }
      if (year < 2020 || year > new Date().getFullYear() + 1) {
        return res.status(400).json({ error: 'Please provide a valid year' });
      }

      const report = await CISAService.generateMonthlyReport(month, year);

      res.setHeader('Content-Type', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      res.setHeader('Content-Disposition', `attachment; filename="${report.filename}"`);
      res.send(report.buffer);
    } catch (error) {
      console.error('Error generating CISA report:', error);
      res.status(500).json({ error: 'Failed to generate CISA report', message: error.message });
    }
  },

  // Preview scraped CISA advisories for a month/year without generating a file
  async previewAdvisories(req, res) {
    try {
      const { month, year, page: rawPage, pageSize: rawPageSize } = req.body;
      const page = Math.max(parseInt(rawPage || 1, 10), 1);
      const pageSize = Math.min(Math.max(parseInt(rawPageSize || 10, 10), 1), 100);

      if (!month || !year) {
        return res.status(400).json({ error: 'Month and year are required' });
      }
      if (month < 1 || month > 12) {
        return res.status(400).json({ error: 'Month must be between 1 and 12' });
      }

      const advisories = await CISAService.scrapeAdvisories(month, year);

      const totalFound = advisories.length;
      const totalPages = Math.max(Math.ceil(totalFound / pageSize), 1);
      const startIndex = (page - 1) * pageSize;
      const pageItems = advisories.slice(startIndex, startIndex + pageSize);

      res.json({
        month: CISAService.getMonthName(month),
        year,
        count: pageItems.length,
        totalFound,
        page,
        pageSize,
        totalPages,
        advisories: pageItems
      });
    } catch (error) {
      console.error('Error previewing CISA advisories:', error);
      res.status(500).json({ error: 'Failed to preview CISA advisories', message: error.message });
    }
  }
};

module.exports = cisaController;
