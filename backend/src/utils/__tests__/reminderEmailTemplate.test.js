const { buildReminderDigest, describeMissingFields } = require('../reminderEmailTemplate');

const user = { username: 'amna.rashid', email: 'amna.rashid@advisorytracker.com' };

describe('describeMissingFields (compensatory controls)', () => {
  // Regression: the original template used an either/or ternary
  // (!details ? 'Details' : 'Estimated Time'), so when BOTH were blank it
  // only ever reported "Details". Every compensatory row currently flagged in
  // the real database has both blank, so this was wrong 100% of the time -
  // the user fixed Details, re-ran, and got nagged again for Estimated Time.
  it('reports BOTH fields when both are missing', () => {
    expect(describeMissingFields({ compensatory_controls_details: null, estimated_time: null }))
      .toBe('Details, Estimated Time');
  });

  it('reports only Details when just details are missing', () => {
    expect(describeMissingFields({ compensatory_controls_details: null, estimated_time: '2 weeks' }))
      .toBe('Details');
  });

  it('reports only Estimated Time when just that is missing', () => {
    expect(describeMissingFields({ compensatory_controls_details: 'Firewall ACL', estimated_time: null }))
      .toBe('Estimated Time');
  });

  it('treats empty strings as missing, not as filled in', () => {
    expect(describeMissingFields({ compensatory_controls_details: '', estimated_time: '' }))
      .toBe('Details, Estimated Time');
  });

  it('reports None when both are filled in', () => {
    expect(describeMissingFields({ compensatory_controls_details: 'Firewall ACL', estimated_time: '2 weeks' }))
      .toBe('None');
  });
});

describe('buildReminderDigest', () => {
  it('omits every section when the recipient has no issues', () => {
    const { html, text } = buildReminderDigest(user, {});
    expect(html).not.toContain('Sheet(s) Not Started');
    expect(html).not.toContain('Patching Overdue');
    expect(html).not.toContain('Compensatory Controls Incomplete');
    expect(text).not.toContain('SHEETS NOT STARTED');
  });

  it('renders only the sections that have rows', () => {
    const { html } = buildReminderDigest(user, {
      patchingOverdue: [{ product_name: 'SINEC NMS', oem_vendor: 'Siemens', risk_level: 'High' }]
    });
    expect(html).toContain('Patching Overdue');
    expect(html).toContain('SINEC NMS');
    expect(html).not.toContain('Sheet(s) Not Started');
    expect(html).not.toContain('Compensatory Controls Incomplete');
  });

  it('combines all three triggers into one email', () => {
    const { html } = buildReminderDigest(user, {
      sheetOverdue: [{ sheet_title: 'Report - 2026-January', team_name: 'IT', deadline: '2026-02-05' }],
      patchingOverdue: [{ product_name: 'SINEC NMS', oem_vendor: 'Siemens', risk_level: 'High' }],
      compensatoryIncomplete: [{ product_name: 'lib60870', oem_vendor: 'MZ Automation', risk_level: 'Medium' }]
    });
    expect(html).toContain('Sheet(s) Not Started');
    expect(html).toContain('Patching Overdue');
    expect(html).toContain('Compensatory Controls Incomplete');
  });

  // Regression: values come from admin-uploaded Excel and scraped CISA
  // advisories and were previously interpolated raw into the HTML.
  it('escapes untrusted product/vendor names instead of emitting raw HTML', () => {
    const { html } = buildReminderDigest(user, {
      patchingOverdue: [{
        product_name: '<script>alert(1)</script>',
        oem_vendor: 'Health & Safety Ltd',
        risk_level: 'Critical'
      }]
    });
    expect(html).not.toContain('<script>alert(1)</script>');
    expect(html).toContain('&lt;script&gt;alert(1)&lt;/script&gt;');
    expect(html).toContain('Health &amp; Safety Ltd');
  });

  it('escapes the recipient name in the greeting', () => {
    const { html } = buildReminderDigest({ username: '<b>evil</b>', email: 'x@y.com' }, {});
    expect(html).not.toContain('<b>evil</b>');
    expect(html).toContain('&lt;b&gt;evil&lt;/b&gt;');
  });

  it('sorts overdue sheets oldest-deadline-first so a long backlog reads in order', () => {
    const { text } = buildReminderDigest(user, {
      sheetOverdue: [
        { sheet_title: 'March', team_name: 'IT', deadline: '2026-04-05' },
        { sheet_title: 'January', team_name: 'IT', deadline: '2026-02-05' },
        { sheet_title: 'February', team_name: 'IT', deadline: '2026-03-05' }
      ]
    });
    expect(text.indexOf('January')).toBeLessThan(text.indexOf('February'));
    expect(text.indexOf('February')).toBeLessThan(text.indexOf('March'));
  });

  it('shows a count next to each section heading', () => {
    const { html } = buildReminderDigest(user, {
      sheetOverdue: [
        { sheet_title: 'A', deadline: '2026-02-05' },
        { sheet_title: 'B', deadline: '2026-03-05' }
      ]
    });
    expect(html).toContain('Sheet(s) Not Started (2)');
  });

  it('carries the missing-fields label through to both HTML and text', () => {
    const issues = {
      compensatoryIncomplete: [{
        product_name: 'lib60870',
        oem_vendor: 'MZ Automation',
        risk_level: 'Medium',
        compensatory_controls_details: null,
        estimated_time: null
      }]
    };
    const { html, text } = buildReminderDigest(user, issues);
    expect(html).toContain('Details, Estimated Time');
    expect(text).toContain('missing Details, Estimated Time');
  });

  it('always returns a subject and a plain-text alternative', () => {
    const { subject, text } = buildReminderDigest(user, {});
    expect(subject).toBe('Advisory Tracker - Outstanding Items Requiring Your Attention');
    expect(typeof text).toBe('string');
    expect(text.length).toBeGreaterThan(0);
  });
});
