// Sort ranking and column-value extraction for the team sheet entries
// table. Split out of TeamSheetEditor so the sort model can be reasoned
// about (and unit tested) independently of the 1000+ line form component.

export const RISK_RANK = {
  Critical: 4,
  High: 3,
  Medium: 2,
  Low: 1
};

export const DEPLOYED_RANK = {
  Y: 1,
  N: 0
};

export const STATUS_RANK = {
  'Not Started': 1,
  'In Progress': 2,
  'Blocked': 3,
  'Completed': 4
};

/**
 * Extract the value used to sort `entry` by `column`. Columns backed by the
 * team's in-progress edits (deployed/impl_date/status) read from `responses`
 * rather than the entry itself, since that's the data the user actually sees
 * changing as they fill the form.
 */
export function getSortableValue(entry, column, responses) {
  const entryId = entry.original_entry_id || entry.id;

  switch (column) {
    case 'vendor':
      return (entry.vendor_name || entry.oem_vendor || '').toLowerCase();

    case 'product':
      return (entry.product_name || '').toLowerCase();

    case 'risk':
      return RISK_RANK[entry.original_risk_level || entry.risk_level] || 0;

    case 'deployed':
      return DEPLOYED_RANK[responses[entryId]?.deployed_in_ke] ?? -1;

    case 'impl_date': {
      const date = responses[entryId]?.implementation_date;
      return date ? new Date(date).getTime() : null;
    }

    case 'status':
      return STATUS_RANK[responses[entryId]?.current_status] || 0;

    default:
      return '';
  }
}

export function sortEntries(entriesToSort, sortConfig, responses) {
  if (!sortConfig.column) return entriesToSort;

  return [...entriesToSort].sort((a, b) => {
    const valA = getSortableValue(a, sortConfig.column, responses);
    const valB = getSortableValue(b, sortConfig.column, responses);

    if (sortConfig.column === 'impl_date') {
      if (valA === null && valB === null) return 0;
      if (valA === null) return 1;
      if (valB === null) return -1;
      return sortConfig.direction === 'asc' ? valB - valA : valA - valB;
    }

    if (valA < valB) return sortConfig.direction === 'asc' ? -1 : 1;
    if (valA > valB) return sortConfig.direction === 'asc' ? 1 : -1;
    return 0;
  });
}
