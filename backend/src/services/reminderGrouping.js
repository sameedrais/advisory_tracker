// Pure grouping step of the reminder run, extracted from ReminderService so
// it can be unit-tested without a database. This is the piece that enforces
// the core rule: ONE email per person per run, no matter how many issues
// they have or how many triggers fired - all of it lands in one digest.

const BUCKETS = ['sheetOverdue', 'patchingOverdue', 'compensatoryIncomplete'];

/**
 * Fans every flagged row out to the active members of its team, collapsing
 * per-person so each recipient appears exactly once.
 *
 * @param {Object} params
 * @param {Array}  params.sheetOverdueRows
 * @param {Array}  params.patchingOverdueRows
 * @param {Array}  params.compensatoryIncompleteRows
 * @param {Map<number, Array<{id:number, username:string, email:string}>>} params.membersByTeam
 * @returns {{recipients: Array, teamsWithNoActiveMembers: Array<number>}}
 *   recipients: [{ user, teamId, sheetOverdue[], patchingOverdue[], compensatoryIncomplete[] }]
 */
function groupIssuesByRecipient({
  sheetOverdueRows = [],
  patchingOverdueRows = [],
  compensatoryIncompleteRows = [],
  membersByTeam = new Map()
}) {
  const recipientMap = new Map();
  const teamsWithNoActiveMembers = new Set();

  const addIssues = (rows, bucket) => {
    for (const row of rows) {
      const members = membersByTeam.get(row.team_id) || [];

      // Issues for a team with nobody to notify must not vanish silently -
      // surface them so an admin can see work exists with no owner.
      if (members.length === 0) {
        teamsWithNoActiveMembers.add(row.team_id);
        continue;
      }

      for (const member of members) {
        if (!recipientMap.has(member.id)) {
          recipientMap.set(member.id, {
            user: member,
            teamId: row.team_id,
            teamName: row.team_name || null,
            sheetOverdue: [],
            patchingOverdue: [],
            compensatoryIncomplete: []
          });
        }
        recipientMap.get(member.id)[bucket].push(row);
      }
    }
  };

  addIssues(sheetOverdueRows, 'sheetOverdue');
  addIssues(patchingOverdueRows, 'patchingOverdue');
  addIssues(compensatoryIncompleteRows, 'compensatoryIncomplete');

  return {
    recipients: [...recipientMap.values()],
    teamsWithNoActiveMembers: [...teamsWithNoActiveMembers]
  };
}

/** Per-recipient issue counts, used for the admin's pre-send preview. */
function summariseRecipient(recipient) {
  return {
    userId: recipient.user.id,
    username: recipient.user.username,
    email: recipient.user.email,
    teamName: recipient.teamName,
    counts: BUCKETS.reduce((acc, bucket) => {
      acc[bucket] = recipient[bucket].length;
      return acc;
    }, {}),
    totalIssues: BUCKETS.reduce((sum, bucket) => sum + recipient[bucket].length, 0)
  };
}

module.exports = { groupIssuesByRecipient, summariseRecipient, BUCKETS };
