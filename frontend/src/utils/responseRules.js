// Field interdependency rules for a team sheet response - split out of
// TeamSheetEditor so the business rules (what clears/disables what) are in
// one place instead of buried inside a state setter.

// Fields disabled in the entries table once "Deployed in KE?" is "No" -
// mirrors the auto N/A cascade in applyFieldChange below.
const FIELDS_DISABLED_WHEN_NOT_DEPLOYED = [
  'sites',
  'current_status',
  'vendor_contacted',
  'vendor_contact_date',
  'patching_est_release_date',
  'implementation_date',
  'compensatory_controls_provided',
  'compensatory_controls_details',
  'estimated_time',
  'patching'
];

export function isFieldDisabledWhenNotDeployed(responses, entryId, fieldName) {
  const isNotDeployed = responses[entryId]?.deployed_in_ke === 'N';
  return isNotDeployed && FIELDS_DISABLED_WHEN_NOT_DEPLOYED.includes(fieldName);
}

/**
 * Returns the next value for a single response given a field change,
 * applying the same cascading clears the form has always had:
 * - "Deployed in KE?" -> "No" blanks/marks every dependent field N/A
 * - clearing "Vendor Contacted" clears its contact date
 * - clearing "Compensatory Controls Provided" clears its details/estimate
 * - moving status out of the active states clears the implementation date
 * - turning off patching clears its date fields
 */
export function applyFieldChange(previousResponse, field, value) {
  const next = { ...previousResponse, [field]: value };

  if (field === 'deployed_in_ke' && value === 'N') {
    next.sites = [];
    next.current_status = 'N/A';
    next.vendor_contacted = 'N/A';
    next.vendor_contact_date = '';
    next.patching_est_release_date = '';
    next.implementation_date = '';
    next.compensatory_controls_provided = 'N/A';
    next.compensatory_controls_details = '';
    next.estimated_time = 'N/A';
    next.patching = 'N/A';
  }

  if (field === 'vendor_contacted' && value !== 'Y') {
    next.vendor_contact_date = '';
  }

  if (field === 'compensatory_controls_provided' && value !== 'Y') {
    next.compensatory_controls_details = '';
    next.estimated_time = '';
  }

  if (field === 'current_status' && !['In Progress', 'Completed', 'Blocked'].includes(value)) {
    next.implementation_date = '';
  }

  if (field === 'patching' && (value === 'N' || value === 'N/A' || value === 'No')) {
    next.patching_est_release_date = '';
    next.implementation_date = '';
  }

  return next;
}
