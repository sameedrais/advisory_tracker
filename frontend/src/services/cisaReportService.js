import apiClient from './api';

// axios with responseType: 'blob' puts the error body in error.response.data
// as a Blob even when the server sent JSON, so the usual
// error.response.data.message shortcut silently comes back undefined on a
// failed report generation. Read it back out as text first.
async function extractBlobErrorMessage(error, fallback) {
  const data = error.response?.data;
  if (data instanceof Blob) {
    try {
      const text = await data.text();
      return JSON.parse(text).message || fallback;
    } catch {
      return fallback;
    }
  }
  return error.response?.data?.message || fallback;
}

class CISAReportService {

  /**
   * Preview CISA advisories for a specific month/year
   * @param {number} month - Month (1-12)
   * @param {number} year - Year
   * @returns {Promise<Object>} Preview data
   */
  async previewAdvisories(month, year, page = 1, pageSize = 10) {
    try {
      // Longer timeout than apiClient's default 10s - scraping CISA's paginated
      // site plus enriching each advisory's page can take well over 10s for
      // months with many advisories (matches the reminders flow's timeout).
      const response = await apiClient.post('/admin/preview-cisa-advisories', { month, year, page, pageSize }, { timeout: 120000 });
      return response.data;
    } catch (error) {
      console.error('Error previewing CISA advisories:', error);
      throw new Error(error.response?.data?.message || 'Failed to preview advisories');
    }
  }

  /**
   * Generate and download CISA advisory Excel report
   * @param {number} month - Month (1-12)
   * @param {number} year - Year
   * @returns {Promise<void>}
   */
  async generateReport(month, year) {
    try {
      // Same rationale as previewAdvisories - the underlying scrape can take
      // well over the default 10s timeout for months with many advisories.
      const response = await apiClient.post('/admin/generate-cisa-report', { month, year }, {
        responseType: 'blob',
        timeout: 120000
      });

      const contentDisposition = response.headers['content-disposition'];
      const filename = contentDisposition
        ? contentDisposition.split('filename=')[1].replace(/"/g, '')
        : `CISA_Advisories_${month}_${year}.xlsx`;

      const url = window.URL.createObjectURL(response.data);
      const link = document.createElement('a');
      link.href = url;
      link.download = filename;
      document.body.appendChild(link);
      link.click();
      document.body.removeChild(link);
      window.URL.revokeObjectURL(url);

      return { success: true, filename };
    } catch (error) {
      console.error('Error generating CISA report:', error);
      throw new Error(await extractBlobErrorMessage(error, 'Failed to generate report'));
    }
  }

  /**
   * Get month name from number
   * @param {number} month - Month number (1-12)
   * @returns {string} Month name
   */
  getMonthName(month) {
    const monthNames = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return monthNames[month - 1] || 'Unknown';
  }

  /**
   * Get list of months for dropdown
   * @returns {Array} Array of month objects
   */
  getMonthOptions() {
    return [
      { value: 1, label: 'January' },
      { value: 2, label: 'February' },
      { value: 3, label: 'March' },
      { value: 4, label: 'April' },
      { value: 5, label: 'May' },
      { value: 6, label: 'June' },
      { value: 7, label: 'July' },
      { value: 8, label: 'August' },
      { value: 9, label: 'September' },
      { value: 10, label: 'October' },
      { value: 11, label: 'November' },
      { value: 12, label: 'December' }
    ];
  }

  /**
   * Get list of years for dropdown
   * @returns {Array} Array of year objects
   */
  getYearOptions() {
    const currentYear = new Date().getFullYear();
    const years = [];
    
    // Add years from 2020 to current year + 1
    for (let year = 2020; year <= currentYear + 1; year++) {
      years.push({ value: year, label: year.toString() });
    }
    
    return years.reverse(); // Most recent first
  }
}

const cisaReportService = new CISAReportService();
export default cisaReportService;
