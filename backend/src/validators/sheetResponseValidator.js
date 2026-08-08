// sheet_entries carries CHECK constraints for the Y/N fields, but
// sheet_responses - the table teams actually write to, and the one every
// dashboard counts - has none, and these routes only ever filtered which
// field NAMES were accepted, never their values. `{"vendor_contacted":"MAYBE"}`
// and `{"deployed_in_ke":"BANANA"}` were both persisted verbatim, so any
// count of deployed_in_ke = 'Y' silently undercounts. Over-length values
// surfaced as a raw 500 rather than a validation error.
const YES_NO_FIELDS = ['deployed_in_ke', 'vendor_contacted', 'compensatory_controls_provided'];
const YES_NO_VALUES = ['Y', 'N', 'Yes', 'No'];

// vendor_contacted and compensatory_controls_provided become "not applicable" once
// deployed_in_ke is 'N': the frontend auto-clears both to 'N/A' (TeamSheetEditor.js
// handleResponseChange), and compensatory_controls_provided also offers 'N/A' as a
// directly selectable dropdown option. deployed_in_ke itself has no such option and
// must stay a strict Y/N. Without this, every deployed_in_ke Yes->No edit 400'd here
// before the DB write (or audit log) ever ran (BUG: deployed-in-ke-no-save).
const FIELDS_ALLOWING_NA = ['vendor_contacted', 'compensatory_controls_provided'];

const MAX_LENGTHS = {
  deployed_in_ke: 50,
  vendor_contacted: 10,
  compensatory_controls_provided: 10,
  compensatory_controls_details: 255,
  estimated_time: 255,
  current_status: 255,
  status: 255
};

// The full set of sheet_responses columns a team member may write via the
// draft/status update endpoints. Previously declared identically in three
// separate places (team-responses.js's /status and /draft handlers, plus
// SheetService.submitTeamSheet's actualValidColumns) - kept here as the
// single source so the three can never drift apart again.
const RESPONSE_WRITABLE_FIELDS = [
  'status', 'current_status', 'deployed_in_ke', 'vendor_contact_date',
  'patching_est_release_date', 'implementation_date', 'estimated_completion_date',
  'vendor_contacted', 'compensatory_controls_provided', 'compensatory_controls_details',
  'estimated_time', 'comments', 'sites'
];

/**
 * Returns an error string when the payload is invalid, otherwise null.
 * Empty string and null are treated as "cleared", which callers already
 * normalise to NULL before writing.
 */
function validateResponsePayload(payload) {
  for (const field of YES_NO_FIELDS) {
    const value = payload[field];
    if (value === undefined || value === null || value === '') continue;
    const allowedValues = FIELDS_ALLOWING_NA.includes(field) ? [...YES_NO_VALUES, 'N/A'] : YES_NO_VALUES;
    if (!allowedValues.includes(value)) {
      return `Invalid value for ${field}. Expected one of: ${allowedValues.join(', ')}.`;
    }
  }
  for (const [field, max] of Object.entries(MAX_LENGTHS)) {
    const value = payload[field];
    if (typeof value === 'string' && value.length > max) {
      return `${field} is too long (${value.length} characters, maximum ${max}).`;
    }
  }
  return null;
}

/**
 * Filters an incoming update payload down to the writable column whitelist,
 * normalising sites to a deduplicated JSON array and empty strings to NULL.
 * Shared by the draft and status-update write paths.
 */
function filterResponseUpdate(updateData, allowedFields = RESPONSE_WRITABLE_FIELDS) {
  const filtered = {};
  Object.keys(updateData).forEach(key => {
    if (!allowedFields.includes(key) || updateData[key] === undefined) return;
    if (key === 'sites') {
      const rawSites = Array.isArray(updateData.sites) ? updateData.sites : [];
      const normalizedSites = [...new Set(rawSites.map(s => String(s).trim()).filter(Boolean))];
      filtered.sites = JSON.stringify(normalizedSites);
    } else {
      filtered[key] = updateData[key] === '' ? null : updateData[key];
    }
  });

  // Site only applies when the product is deployed in KE.
  if (filtered.deployed_in_ke === 'N' && filtered.sites === undefined) {
    filtered.sites = JSON.stringify([]);
  }

  return filtered;
}

module.exports = {
  YES_NO_FIELDS,
  YES_NO_VALUES,
  FIELDS_ALLOWING_NA,
  MAX_LENGTHS,
  RESPONSE_WRITABLE_FIELDS,
  validateResponsePayload,
  filterResponseUpdate
};
