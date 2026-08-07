const db = require('../config/db');

// Standalone copy of the "latest team response wins, fall back to the
// entry's imported default" pattern established in routes/dashboard.js
// (KE_YES_CLAUSE / NOT_COMPLETED_CLAUSE / latestTeamResponseSubquery).
// Deliberately not imported from there - dashboard.js backs several
// already-correct, interdependent widgets and this feature needs extra
// columns dashboard.js's subquery doesn't select, so a small independent
// copy is lower-risk than refactoring a working, sensitive file.

function latestTeamResponseSubquery(extraColumns = []) {
  return db('sheet_responses')
    .distinctOn(['team_sheet_id', 'original_entry_id'])
    .select('team_sheet_id', 'original_entry_id', 'current_status', 'deployed_in_ke', ...extraColumns)
    .orderBy('team_sheet_id', 'asc')
    .orderBy('original_entry_id', 'asc')
    .orderBy('updated_at', 'desc');
}

// deployed_in_ke / compensatory_controls_provided have historically been
// written as both 'Y'/'N' and 'Yes'/'No' - tolerate both.
const tolerantYesClause = (column) => `
  LOWER(COALESCE(NULLIF(latest_response.${column}, ''), NULLIF(sheet_entries.${column}, ''), '')) IN ('y', 'yes')
`;

// compensatory_controls_details / estimated_time are authored by the team on
// their own response - the imported advisory never carries them (verified: 0
// populated rows in sheet_entries). Falling back to sheet_entries here, as a
// tolerant clause would, could only ever produce a false negative: a stale
// import value masking a field the team genuinely left blank. So these read
// the team's response only. (deployed_in_ke is different - there the import
// IS the meaningful default, so KE_YES_CLAUSE keeps its fallback.)
const responseOnlyBlankClause = (column) => `
  NULLIF(latest_response.${column}, '') IS NULL
`;

const KE_YES_CLAUSE = tolerantYesClause('deployed_in_ke');
const COMPENSATORY_PROVIDED_YES_CLAUSE = tolerantYesClause('compensatory_controls_provided');

const NOT_COMPLETED_CLAUSE = `
  COALESCE(
    NULLIF(latest_response.current_status, ''),
    NULLIF(sheet_entries.current_status, ''),
    NULLIF(sheet_entries.status, '')
  ) IS DISTINCT FROM 'Completed'
`;

const IMPLEMENTATION_DATE_PAST_CLAUSE = `
  COALESCE(latest_response.implementation_date, sheet_entries.implementation_date) < CURRENT_DATE
`;

const COMPENSATORY_DETAILS_BLANK_CLAUSE = responseOnlyBlankClause('compensatory_controls_details');
const ESTIMATED_TIME_BLANK_CLAUSE = responseOnlyBlankClause('estimated_time');

module.exports = {
  latestTeamResponseSubquery,
  KE_YES_CLAUSE,
  NOT_COMPLETED_CLAUSE,
  COMPENSATORY_PROVIDED_YES_CLAUSE,
  IMPLEMENTATION_DATE_PAST_CLAUSE,
  COMPENSATORY_DETAILS_BLANK_CLAUSE,
  ESTIMATED_TIME_BLANK_CLAUSE
};
