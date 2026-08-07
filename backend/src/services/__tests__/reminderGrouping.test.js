const { groupIssuesByRecipient, summariseRecipient } = require('../reminderGrouping');

const alice = { id: 1, username: 'alice', email: 'alice@ke.com.pk' };
const bob = { id: 2, username: 'bob', email: 'bob@ke.com.pk' };
const carol = { id: 3, username: 'carol', email: 'carol@ke.com.pk' };

// Team 10 = Cyber Security (alice + bob), Team 20 = IT (carol),
// Team 30 = a team with outstanding work but nobody active to notify.
const membersByTeam = new Map([
  [10, [alice, bob]],
  [20, [carol]],
  [30, []]
]);

describe('groupIssuesByRecipient', () => {
  it('gives one person a single entry holding issues from all three triggers', () => {
    const { recipients } = groupIssuesByRecipient({
      sheetOverdueRows: [{ team_id: 20, team_name: 'IT', sheet_title: 'January' }],
      patchingOverdueRows: [{ team_id: 20, team_name: 'IT', product_name: 'SINEC NMS' }],
      compensatoryIncompleteRows: [{ team_id: 20, team_name: 'IT', product_name: 'lib60870' }],
      membersByTeam
    });

    expect(recipients).toHaveLength(1);
    expect(recipients[0].user).toEqual(carol);
    expect(recipients[0].sheetOverdue).toHaveLength(1);
    expect(recipients[0].patchingOverdue).toHaveLength(1);
    expect(recipients[0].compensatoryIncomplete).toHaveLength(1);
  });

  it('never produces more than one entry per person, however many rows they have', () => {
    const { recipients } = groupIssuesByRecipient({
      patchingOverdueRows: [
        { team_id: 20, product_name: 'A' },
        { team_id: 20, product_name: 'B' },
        { team_id: 20, product_name: 'C' }
      ],
      membersByTeam
    });

    expect(recipients).toHaveLength(1);
    expect(recipients[0].patchingOverdue).toHaveLength(3);
  });

  it('fans one team row out to every active member of that team', () => {
    const { recipients } = groupIssuesByRecipient({
      sheetOverdueRows: [{ team_id: 10, team_name: 'Cyber Security', sheet_title: 'January' }],
      membersByTeam
    });

    expect(recipients.map(r => r.user.id).sort()).toEqual([1, 2]);
    recipients.forEach(r => expect(r.sheetOverdue).toHaveLength(1));
  });

  it('keeps each team\'s issues separate - members are not sent another team\'s rows', () => {
    const { recipients } = groupIssuesByRecipient({
      patchingOverdueRows: [
        { team_id: 10, product_name: 'CyberProduct' },
        { team_id: 20, product_name: 'ITProduct' }
      ],
      membersByTeam
    });

    const byId = Object.fromEntries(recipients.map(r => [r.user.id, r]));
    expect(byId[1].patchingOverdue.map(r => r.product_name)).toEqual(['CyberProduct']);
    expect(byId[3].patchingOverdue.map(r => r.product_name)).toEqual(['ITProduct']);
  });

  it('flags teams that have issues but no active members, and emails nobody for them', () => {
    const { recipients, teamsWithNoActiveMembers } = groupIssuesByRecipient({
      patchingOverdueRows: [{ team_id: 30, product_name: 'Orphaned' }],
      membersByTeam
    });

    expect(recipients).toHaveLength(0);
    expect(teamsWithNoActiveMembers).toEqual([30]);
  });

  it('produces no recipients at all when nothing is flagged', () => {
    const { recipients, teamsWithNoActiveMembers } = groupIssuesByRecipient({ membersByTeam });
    expect(recipients).toEqual([]);
    expect(teamsWithNoActiveMembers).toEqual([]);
  });

  it('treats a team absent from membersByTeam as having nobody to notify', () => {
    const { recipients, teamsWithNoActiveMembers } = groupIssuesByRecipient({
      patchingOverdueRows: [{ team_id: 999, product_name: 'Unknown team' }],
      membersByTeam
    });

    expect(recipients).toHaveLength(0);
    expect(teamsWithNoActiveMembers).toEqual([999]);
  });
});

describe('summariseRecipient (admin pre-send preview)', () => {
  it('reports per-bucket and total issue counts', () => {
    const { recipients } = groupIssuesByRecipient({
      sheetOverdueRows: [{ team_id: 20, team_name: 'IT' }, { team_id: 20, team_name: 'IT' }],
      patchingOverdueRows: [{ team_id: 20, team_name: 'IT' }],
      membersByTeam
    });

    expect(summariseRecipient(recipients[0])).toEqual({
      userId: 3,
      username: 'carol',
      email: 'carol@ke.com.pk',
      teamName: 'IT',
      counts: { sheetOverdue: 2, patchingOverdue: 1, compensatoryIncomplete: 0 },
      totalIssues: 3
    });
  });
});
