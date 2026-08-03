// Shared defense against CSV/Excel formula injection (CWE-1236, aka "CSV
// injection"). Any cell value that starts with =, +, -, @, or a tab/CR
// character is interpreted as a formula by Excel/LibreOffice/Sheets when the
// file is opened - e.g. a comment field containing `=cmd|'/c calc'!A1` or
// `=HYPERLINK("http://evil","click")` executes/renders as a live formula for
// whoever opens the export, not as plain text. Prefixing a leading single
// quote forces spreadsheet apps to treat the value as literal text while
// leaving it human-readable, and is the standard mitigation recommended by
// OWASP's CSV Injection cheat sheet.

const DANGEROUS_LEADING_CHARS = ['=', '+', '-', '@', '\t', '\r'];

function sanitizeCellValue(value) {
  if (value === null || value === undefined) return value;

  const str = String(value);
  if (str.length === 0) return str;

  if (DANGEROUS_LEADING_CHARS.includes(str[0])) {
    return `'${str}`;
  }

  return str;
}

module.exports = { sanitizeCellValue };
