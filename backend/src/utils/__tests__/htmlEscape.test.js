const { escapeHtml } = require('../htmlEscape');

describe('escapeHtml (HTML email injection guard)', () => {
  it('escapes all five HTML-special characters', () => {
    expect(escapeHtml('&')).toBe('&amp;');
    expect(escapeHtml('<')).toBe('&lt;');
    expect(escapeHtml('>')).toBe('&gt;');
    expect(escapeHtml('"')).toBe('&quot;');
    expect(escapeHtml("'")).toBe('&#39;');
  });

  it('escapes real product names from the advisory data', () => {
    // This exact product name exists in sheet_entries - a bare & is invalid
    // HTML and renders inconsistently across mail clients.
    expect(escapeHtml('Core Flight System (cFS) Health & Safety (HS) Application'))
      .toBe('Core Flight System (cFS) Health &amp; Safety (HS) Application');
  });

  it('neutralises markup that would otherwise break out of a table cell', () => {
    expect(escapeHtml('<script>alert(1)</script>'))
      .toBe('&lt;script&gt;alert(1)&lt;/script&gt;');
    expect(escapeHtml('</td></tr><tr><td>injected'))
      .toBe('&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td&gt;injected');
  });

  it('escapes every occurrence, not just the first', () => {
    expect(escapeHtml('a & b & c')).toBe('a &amp; b &amp; c');
  });

  it('turns null/undefined into an empty string rather than "null"', () => {
    expect(escapeHtml(null)).toBe('');
    expect(escapeHtml(undefined)).toBe('');
  });

  it('coerces non-string values to strings', () => {
    expect(escapeHtml(42)).toBe('42');
    expect(escapeHtml(0)).toBe('0');
    expect(escapeHtml(false)).toBe('false');
  });

  it('leaves ordinary text untouched', () => {
    expect(escapeHtml('Siemens SINEC NMS')).toBe('Siemens SINEC NMS');
    expect(escapeHtml('')).toBe('');
  });
});
