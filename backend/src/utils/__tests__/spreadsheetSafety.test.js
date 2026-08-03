const { sanitizeCellValue } = require('../spreadsheetSafety');

describe('sanitizeCellValue (CSV/Excel formula injection guard)', () => {
  it('prefixes values starting with =, +, -, @ with a single quote', () => {
    expect(sanitizeCellValue('=cmd|"/c calc"!A1')).toBe('\'=cmd|"/c calc"!A1');
    expect(sanitizeCellValue('+1+1')).toBe("'+1+1");
    expect(sanitizeCellValue('-1+1')).toBe("'-1+1");
    expect(sanitizeCellValue('@SUM(1,1)')).toBe("'@SUM(1,1)");
  });

  it('prefixes values starting with a tab or carriage return', () => {
    expect(sanitizeCellValue('\t=evil()')).toBe("'\t=evil()");
    expect(sanitizeCellValue('\r=evil()')).toBe("'\r=evil()");
  });

  it('leaves ordinary text untouched', () => {
    expect(sanitizeCellValue('Cisco IOS XE')).toBe('Cisco IOS XE');
    expect(sanitizeCellValue('user@example.com is not a formula')).toBe('user@example.com is not a formula');
    expect(sanitizeCellValue('')).toBe('');
  });

  it('passes through null/undefined unchanged', () => {
    expect(sanitizeCellValue(null)).toBeNull();
    expect(sanitizeCellValue(undefined)).toBeUndefined();
  });

  it('coerces non-string values to strings before checking', () => {
    expect(sanitizeCellValue(42)).toBe('42');
    expect(sanitizeCellValue(0)).toBe('0');
  });
});
