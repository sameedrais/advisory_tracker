const { sanitizeCellValue } = require('../../utils/spreadsheetSafety');
const SheetViewService = require('./SheetViewService');

class SheetExportService {
  // Export sheet data with applied filters
  static async exportSheetData(sheetId, filters = {}, format = 'json') {
    try {
      const data = await SheetViewService.getFilteredSheetData(sheetId, filters);

      if (format === 'csv') {
        // Convert to CSV format
        const csv = this.convertToCSV(data.responses);
        return {
          data: csv,
          filename: `sheet_${sheetId}_export_${new Date().toISOString().split('T')[0]}.csv`,
          contentType: 'text/csv'
        };
      }

      return {
        data: data,
        filename: `sheet_${sheetId}_export_${new Date().toISOString().split('T')[0]}.json`,
        contentType: 'application/json'
      };
    } catch (error) {
      throw new Error(`Failed to export sheet data: ${error.message}`);
    }
  }

  // Helper method to convert data to CSV
  static convertToCSV(responses) {
    if (!responses.length) return '';

    // Columns used to be derived from `response.response_data`, a JSON blob
    // that does not exist on these rows, so every export collapsed to just
    // team_name/username/submitted_at - three columns, one of them always
    // empty. Emit the advisory identity from sheet_entries plus the fields the
    // team actually fills in, which is what an export of patching progress is
    // for.
    const headers = [
      'team_name',
      'product_name',
      'oem_vendor',
      'cve',
      'risk_level',
      'deployed_in_ke',
      'current_status',
      'vendor_contacted',
      'vendor_contact_date',
      'patching_est_release_date',
      'implementation_date',
      'estimated_completion_date',
      'compensatory_controls_provided',
      'compensatory_controls_details',
      'estimated_time',
      'comments',
      'updated_by_username',
      'updated_at'
    ];

    const rows = responses.map(response => {
      const row = { ...response, updated_by_username: response.username || '' };
      return headers
        .map(header => {
          const value = row[header];
          const safe = sanitizeCellValue(value === null || value === undefined ? '' : value);
          return `"${safe.toString().replace(/"/g, '""')}"`;
        })
        .join(',');
    });

    return [headers.join(','), ...rows].join('\n');
  }
}

module.exports = SheetExportService;
