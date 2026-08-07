// Values rendered into HTML emails come from admin-uploaded Excel and
// scraped CISA advisories - untrusted input. Product names in the live data
// already contain characters that are invalid raw HTML (e.g. "Health &
// Safety"), and a name containing < or " would break the table layout or
// inject markup. Everything interpolated into an email template must go
// through this first.
const HTML_ENTITIES = {
  '&': '&amp;',
  '<': '&lt;',
  '>': '&gt;',
  '"': '&quot;',
  "'": '&#39;'
};

/**
 * Escapes HTML-special characters. null/undefined become '' so templates
 * can call this unconditionally without producing the string "null".
 * @param {*} value
 * @returns {string}
 */
function escapeHtml(value) {
  if (value === null || value === undefined) return '';
  return String(value).replace(/[&<>"']/g, (char) => HTML_ENTITIES[char]);
}

module.exports = { escapeHtml };
