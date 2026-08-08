const SheetCrudService = require('./sheet/SheetCrudService');
const SheetDistributionService = require('./sheet/SheetDistributionService');
const SheetViewService = require('./sheet/SheetViewService');
const SheetExportService = require('./sheet/SheetExportService');

// SheetService used to be a single 1267-line class covering four distinct
// concerns (CRUD, distribution/lifecycle, admin/team views, export). Split
// into services/sheet/*, each owning one concern - this file is now just the
// public surface every existing caller (controllers/sheetController.js and
// friends) already imports, so nothing calling `SheetService.xxx()` had to
// change.
const SheetService = {
  // CRUD (services/sheet/SheetCrudService.js)
  getAllSheets: (...args) => SheetCrudService.getAllSheets(...args),
  getSheetById: (...args) => SheetCrudService.getSheetById(...args),
  getSheetWithAssignments: (...args) => SheetCrudService.getSheetWithAssignments(...args),
  createMonthlySheet: (...args) => SheetCrudService.createMonthlySheet(...args),
  updateSheet: (...args) => SheetCrudService.updateSheet(...args),
  getSheetResponses: (...args) => SheetCrudService.getSheetResponses(...args),
  getCurrentMonthSheets: (...args) => SheetCrudService.getCurrentMonthSheets(...args),
  getSheetsByStatus: (...args) => SheetCrudService.getSheetsByStatus(...args),
  deleteSheet: (...args) => SheetCrudService.deleteSheet(...args),
  getTeamSheetDetails: (...args) => SheetCrudService.getTeamSheetDetails(...args),
  getAllSheetsWithFilters: (...args) => SheetCrudService.getAllSheetsWithFilters(...args),
  getMonthlySheetSummary: (...args) => SheetCrudService.getMonthlySheetSummary(...args),

  // Distribution / lifecycle (services/sheet/SheetDistributionService.js)
  distributeSheetToTeams: (...args) => SheetDistributionService.distributeSheetToTeams(...args),
  distributeToAllTeams: (...args) => SheetDistributionService.distributeToAllTeams(...args),
  getTeamSheets: (...args) => SheetDistributionService.getTeamSheets(...args),
  startTeamSheet: (...args) => SheetDistributionService.startTeamSheet(...args),
  submitTeamSheet: (...args) => SheetDistributionService.submitTeamSheet(...args),

  // Team/admin views (services/sheet/SheetViewService.js)
  getTeamSheetData: (...args) => SheetViewService.getTeamSheetData(...args),
  getFilteredSheetData: (...args) => SheetViewService.getFilteredSheetData(...args),
  getSheetByTeams: (...args) => SheetViewService.getSheetByTeams(...args),
  getSheetForTeam: (...args) => SheetViewService.getSheetForTeam(...args),
  getAllSheetsWithTeamStatus: (...args) => SheetViewService.getAllSheetsWithTeamStatus(...args),
  getAdminLiveView: (...args) => SheetViewService.getAdminLiveView(...args),
  getTeamLiveUpdates: (...args) => SheetViewService.getTeamLiveUpdates(...args),
  getSheetProgressSummary: (...args) => SheetViewService.getSheetProgressSummary(...args),

  // Export (services/sheet/SheetExportService.js)
  exportSheetData: (...args) => SheetExportService.exportSheetData(...args),
  convertToCSV: (...args) => SheetExportService.convertToCSV(...args)
};

module.exports = SheetService;
