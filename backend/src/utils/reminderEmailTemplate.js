const { escapeHtml } = require('./htmlEscape');

// Pure template builder for the reminder digest email: data in,
// { subject, html, text } out. Deliberately free of nodemailer/db/env so the
// rendering can be unit-tested without sending anything (the previous inline
// version was a 126-line block inside EmailService.sendReminderDigest, which
// is how the "missing fields" and HTML-escaping bugs went unnoticed).

const SECTION_STYLES = {
  sheetOverdue: { bg: '#fff3cd', border: '#ffeaa7', fg: '#856404' },
  patchingOverdue: { bg: '#f8d7da', border: '#f5c6cb', fg: '#721c24' },
  compensatoryIncomplete: { bg: '#d1ecf1', border: '#bee5eb', fg: '#0c5460' }
};

function riskLevelColor(riskLevel) {
  switch (String(riskLevel || '').toLowerCase()) {
    case 'critical': return '#dc3545';
    case 'high': return '#fd7e14';
    case 'medium': return '#ffc107';
    case 'low': return '#28a745';
    default: return '#6c757d';
  }
}

function formatDate(value) {
  if (!value) return 'N/A';
  const date = new Date(value);
  return isNaN(date.getTime()) ? String(value) : date.toLocaleDateString();
}

/**
 * Which compensatory-control field(s) the team still has to fill in.
 * Both can be blank at once - reporting only the first one (as the original
 * either/or ternary did) tells the user to fix half the problem, so they get
 * nagged again on the next run.
 */
function describeMissingFields(item) {
  const missing = [];
  if (!item.compensatory_controls_details) missing.push('Details');
  if (!item.estimated_time) missing.push('Estimated Time');
  return missing.length > 0 ? missing.join(', ') : 'None';
}

// Sheet-overdue lists can be long (a team that never started 7 months of
// sheets gets all 7, by design) - oldest deadline first so the list reads
// as a deliberate, ordered backlog rather than arbitrary DB order.
function sortByDeadline(rows) {
  return [...rows].sort((a, b) => {
    const aTime = a.deadline ? new Date(a.deadline).getTime() : Number.POSITIVE_INFINITY;
    const bTime = b.deadline ? new Date(b.deadline).getTime() : Number.POSITIVE_INFINITY;
    if (isNaN(aTime)) return 1;
    if (isNaN(bTime)) return -1;
    return aTime - bTime;
  });
}

const TH = 'padding: 6px; text-align: left; border-bottom: 1px solid #ddd;';
const TD = 'padding: 6px; border-bottom: 1px solid #eee;';

/**
 * @param {Array<{header: string, cell: (row) => string}>} columns
 *   `cell` must return HTML-safe content (escape inside it).
 */
function renderTable(columns, rows) {
  const head = columns.map(col => `<th style="${TH}">${escapeHtml(col.header)}</th>`).join('');
  const body = rows.map(row => `
            <tr>${columns.map(col => `<td style="${TD}">${col.cell(row)}</td>`).join('')}</tr>`).join('');
  return `
        <table style="width: 100%; border-collapse: collapse;">
          <tr style="background-color: #f8f9fa;">${head}</tr>${body}
        </table>`;
}

function renderSection({ tone, heading, intro, columns, rows }) {
  if (rows.length === 0) return '';
  const style = SECTION_STYLES[tone];
  return `
      <div style="background-color: ${style.bg}; border: 1px solid ${style.border}; padding: 15px; border-radius: 5px; margin: 20px 0;">
        <h3 style="color: ${style.fg}; margin-top: 0;">${heading} (${rows.length})</h3>
        <p style="color: ${style.fg};">${intro}</p>${renderTable(columns, rows)}
      </div>`;
}

function riskBadge(riskLevel) {
  return `<span style="background-color: ${riskLevelColor(riskLevel)}; color: white; padding: 2px 8px; border-radius: 3px;">${escapeHtml(riskLevel || 'Unknown')}</span>`;
}

const PRODUCT_COLUMNS = [
  { header: 'Product', cell: (r) => escapeHtml(r.product_name || 'N/A') },
  { header: 'Vendor', cell: (r) => escapeHtml(r.oem_vendor || 'N/A') },
  { header: 'Risk', cell: (r) => riskBadge(r.risk_level) }
];

/**
 * Builds the consolidated reminder email for one recipient.
 * @param {Object} user - { username, email }
 * @param {Object} issues - { sheetOverdue, patchingOverdue, compensatoryIncomplete }
 * @returns {{subject: string, html: string, text: string}}
 */
function buildReminderDigest(user, issues = {}) {
  const sheetOverdue = sortByDeadline(issues.sheetOverdue || []);
  const patchingOverdue = issues.patchingOverdue || [];
  const compensatoryIncomplete = issues.compensatoryIncomplete || [];

  const greetingName = user.username || user.email || 'there';

  const html = `
      <div style="font-family: Arial, sans-serif; max-width: 700px; margin: 0 auto;">
        <h2 style="color: #333; border-bottom: 2px solid #007bff; padding-bottom: 10px;">
          &#9888; Outstanding Advisory Tracker Items
        </h2>
        <p>Hello ${escapeHtml(greetingName)},</p>
        <p>The following items need your attention:</p>
${renderSection({
    tone: 'sheetOverdue',
    heading: '&#128203; Sheet(s) Not Started',
    intro: 'Your team has not started work on these monthly sheets and the deadline has passed.',
    columns: [
      { header: 'Sheet', cell: (r) => escapeHtml(r.sheet_title || 'N/A') },
      { header: 'Team', cell: (r) => escapeHtml(r.team_name || 'N/A') },
      { header: 'Deadline', cell: (r) => escapeHtml(formatDate(r.deadline)) }
    ],
    rows: sheetOverdue
  })}
${renderSection({
    tone: 'patchingOverdue',
    heading: '&#9200; Patching Overdue',
    intro: 'These entries have an implementation date in the past and are not marked Completed.',
    columns: [
      ...PRODUCT_COLUMNS,
      { header: 'Implementation Date', cell: (r) => escapeHtml(formatDate(r.implementation_date)) },
      { header: 'Status', cell: (r) => escapeHtml(r.effective_status || 'N/A') }
    ],
    rows: patchingOverdue
  })}
${renderSection({
    tone: 'compensatoryIncomplete',
    heading: '&#128737; Compensatory Controls Incomplete',
    intro: 'Compensatory Controls is marked "Yes" but the details or estimated time are missing.',
    columns: [
      ...PRODUCT_COLUMNS,
      { header: 'Missing', cell: (r) => escapeHtml(describeMissingFields(r)) }
    ],
    rows: compensatoryIncomplete
  })}
        <div style="text-align: center; margin: 30px 0;">
          <a href="${escapeHtml(process.env.FRONTEND_URL || 'http://localhost:3001')}"
             style="background-color: #007bff; color: white; padding: 12px 24px; text-decoration: none; border-radius: 5px; display: inline-block;">
            Open Advisory Tracker
          </a>
        </div>
        <div style="border-top: 1px solid #ddd; padding-top: 20px; margin-top: 30px; font-size: 12px; color: #666;">
          <p>This is an automated notification from the Advisory Tracker System.</p>
          <p>Please do not reply to this email.</p>
        </div>
      </div>`;

  const lines = ['Outstanding Advisory Tracker Items', '', `Hello ${greetingName},`, ''];
  if (sheetOverdue.length) {
    lines.push(`SHEETS NOT STARTED (${sheetOverdue.length}):`);
    sheetOverdue.forEach(r => lines.push(`- ${r.sheet_title || 'N/A'} (${r.team_name || 'N/A'}) - deadline ${formatDate(r.deadline)}`));
    lines.push('');
  }
  if (patchingOverdue.length) {
    lines.push(`PATCHING OVERDUE (${patchingOverdue.length}):`);
    patchingOverdue.forEach(r => lines.push(`- ${r.product_name || 'N/A'} (${r.oem_vendor || 'N/A'}) - implementation date ${formatDate(r.implementation_date)}, status ${r.effective_status || 'N/A'}`));
    lines.push('');
  }
  if (compensatoryIncomplete.length) {
    lines.push(`COMPENSATORY CONTROLS INCOMPLETE (${compensatoryIncomplete.length}):`);
    compensatoryIncomplete.forEach(r => lines.push(`- ${r.product_name || 'N/A'} (${r.oem_vendor || 'N/A'}) - missing ${describeMissingFields(r)}`));
    lines.push('');
  }
  lines.push('Please review these items in the Advisory Tracker system.');

  return {
    subject: 'Advisory Tracker - Outstanding Items Requiring Your Attention',
    html,
    text: lines.join('\n')
  };
}

module.exports = {
  buildReminderDigest,
  describeMissingFields,
  riskLevelColor,
  formatDate
};
