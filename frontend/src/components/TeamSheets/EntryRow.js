import React from 'react';
import TagInput from '../common/TagInput';

// Single row of the team sheet entries table - split out of
// TeamSheetEditor.js, which was carrying this ~200-line render inline
// alongside all of its data loading, autosave and sort logic.
const EntryRow = ({
  entry,
  response,
  isCompleted,
  isHighlighted,
  monthYearLabel,
  onResponseChange
}) => {
  const entryId = entry.original_entry_id || entry.id;
  const r = response || {};
  const notDeployed = r.deployed_in_ke === 'N';
  const isDeployed = r.deployed_in_ke === 'Y';
  const riskLevel = entry.original_risk_level || entry.risk_level;
  const riskClass = riskLevel ? riskLevel.toLowerCase() : 'unknown';
  const rowClasses = [
    isDeployed ? 'row-deployed-yes' : '',
    isHighlighted ? 'row-highlighted' : ''
  ].filter(Boolean).join(' ');

  const handleChange = (field, value) => onResponseChange(entryId, field, value);

  return (
    <tr key={entry.id} id={`entry-${entryId}`} className={rowClasses}>
      {/* OEM/Vendor */}
      <td className="cell-primary">{entry.vendor_name || entry.oem_vendor || 'N/A'}</td>

      {/* Product Name */}
      <td>
        <div className="cell-primary">{entry.product_name || 'N/A'}</div>
        {entry.product_category && <div className="cell-muted">{entry.product_category}</div>}
      </td>

      {/* Source */}
      <td>
        {entry.source ? (
          <a href={entry.source} target="_blank" rel="noopener noreferrer" style={{ color: 'var(--accent)' }}>
            {entry.source.includes('cisa.gov') ? 'CISA Advisory' : 'Source Link'}
          </a>
        ) : (
          <span className="cell-muted">N/A</span>
        )}
      </td>

      {/* Risk Level */}
      <td><span className={`risk-chip risk-${riskClass}`}>{riskLevel || 'N/A'}</span></td>

      {/* CVE */}
      <td className="cell-muted cve-cell" title={entry.cve || ''}>{entry.cve || 'N/A'}</td>

      {/* Deployed in KE */}
      <td>
        <select
          value={r.deployed_in_ke || 'N'}
          onChange={(e) => handleChange('deployed_in_ke', e.target.value)}
          disabled={isCompleted}
        >
          <option value="Y">Yes</option>
          <option value="N">No</option>
        </select>
      </td>

      {/* Site(s) */}
      <td>
        {notDeployed ? (
          <span className="cell-muted">N/A</span>
        ) : (
          <TagInput
            value={r.sites || []}
            onChange={(sites) => handleChange('sites', sites)}
            disabled={isCompleted}
            placeholder="Add site..."
          />
        )}
      </td>

      {/* Patching (Est. Release Date & Implementation Date) */}
      <td>
        <div className="patching-cell">
          {notDeployed ? (
            <span className="cell-muted">N/A</span>
          ) : (
            <>
              {(r.vendor_contacted === 'Y' || r.current_status === 'In Progress') ? (
                <input
                  type="date"
                  value={r.patching_est_release_date || ''}
                  onChange={(e) => handleChange('patching_est_release_date', e.target.value)}
                  disabled={isCompleted}
                />
              ) : (
                <span className="cell-muted">-</span>
              )}
              {['In Progress', 'Completed', 'Blocked'].includes(r.current_status) ? (
                <input
                  type="date"
                  className={isCompleted ? 'field-editable' : ''}
                  value={r.implementation_date || ''}
                  onChange={(e) => handleChange('implementation_date', e.target.value)}
                  disabled={false} // Always allow implementation date updates
                />
              ) : (
                <span className="cell-muted">-</span>
              )}
            </>
          )}
        </div>
      </td>

      {/* Vendor Contacted */}
      <td>
        {notDeployed ? (
          <span className="cell-muted">N/A</span>
        ) : (
          <>
            <select
              value={r.vendor_contacted || ''}
              onChange={(e) => handleChange('vendor_contacted', e.target.value)}
              disabled={isCompleted}
            >
              <option value="">Select</option>
              <option value="Y">Yes</option>
              <option value="N">No</option>
            </select>
            {r.vendor_contacted === 'Y' && (
              <input
                type="date"
                className="field-stacked"
                value={r.vendor_contact_date || ''}
                onChange={(e) => handleChange('vendor_contact_date', e.target.value)}
                disabled={isCompleted}
              />
            )}
          </>
        )}
      </td>

      {/* Compensatory Controls */}
      <td>
        {notDeployed ? (
          <span className="cell-muted">N/A</span>
        ) : (
          <>
            <select
              value={r.compensatory_controls_provided || ''}
              onChange={(e) => handleChange('compensatory_controls_provided', e.target.value)}
              disabled={isCompleted}
            >
              <option value="">Select</option>
              <option value="Y">Yes</option>
              <option value="N">No</option>
              <option value="N/A">Not Applicable</option>
            </select>
            {r.compensatory_controls_provided === 'Y' && (
              <>
                <textarea
                  className="field-stacked"
                  rows="1"
                  placeholder="Control details..."
                  value={r.compensatory_controls_details || ''}
                  onChange={(e) => handleChange('compensatory_controls_details', e.target.value)}
                  disabled={isCompleted}
                />
                <input
                  type="text"
                  className="field-stacked"
                  placeholder="Est. time"
                  value={r.estimated_time || ''}
                  onChange={(e) => handleChange('estimated_time', e.target.value)}
                  disabled={isCompleted}
                />
              </>
            )}
          </>
        )}
      </td>

      {/* Status */}
      <td>
        {notDeployed ? (
          <span className="cell-muted">N/A</span>
        ) : (
          <div className="status-select-wrap">
            <select
              className={
                r.current_status === 'Completed' ? 'status-completed' :
                r.current_status === 'In Progress' ? 'status-in-progress' :
                r.current_status === 'Blocked' ? 'status-blocked' : ''
              }
              value={r.current_status || ''}
              onChange={(e) => handleChange('current_status', e.target.value)}
              disabled={false} // Always allow status updates
            >
              <option value="">Select Status</option>
              <option value="Not Started">Not Started</option>
              <option value="In Progress">In Progress</option>
              <option value="Blocked">Blocked</option>
              <option value="Completed">Completed</option>
            </select>
            {isCompleted && <div className="field-editable-hint"><i className="fas fa-unlock"></i>Editable</div>}
          </div>
        )}
      </td>

      {/* Comments */}
      <td>
        <textarea
          rows="1"
          placeholder="Add any notes..."
          value={r.comments || ''}
          onChange={(e) => handleChange('comments', e.target.value)}
          disabled={false} // Always allow comments updates
        />
        {isCompleted && <div className="field-editable-hint"><i className="fas fa-unlock"></i>Editable</div>}
      </td>

      {/* Month/Year */}
      <td className="cell-muted">{monthYearLabel}</td>
    </tr>
  );
};

export default EntryRow;
