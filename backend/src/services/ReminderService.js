const db = require('../config/db');
const EmailService = require('./EmailService');
const { logReminderRun } = require('../utils/reminderLogger');
const { groupIssuesByRecipient, summariseRecipient } = require('./reminderGrouping');
const {
  latestTeamResponseSubquery,
  KE_YES_CLAUSE,
  NOT_COMPLETED_CLAUSE,
  COMPENSATORY_PROVIDED_YES_CLAUSE,
  IMPLEMENTATION_DATE_PAST_CLAUSE,
  COMPENSATORY_DETAILS_BLANK_CLAUSE,
  ESTIMATED_TIME_BLANK_CLAUSE
} = require('../utils/reminderMatching');

const ENTRY_COLUMNS = [
  'sheet_entries.id as entry_id',
  'sheet_entries.product_name',
  'sheet_entries.oem_vendor',
  'sheet_entries.cve',
  'sheet_entries.risk_level',
  'team_sheets.team_id',
  'teams.name as team_name',
  'sheets.id as sheet_id',
  'sheets.title as sheet_title'
];

// Sheet distributed ~10th of its month; deadline to at least start it is the
// 5th of the following month. team_sheets rows only exist once a sheet has
// actually been distributed, so no extra "was it sent" filter is needed -
// the join itself guarantees that.
async function findOverdueSheetAssignments() {
  return db('team_sheets')
    .join('sheets', 'sheets.id', 'team_sheets.sheet_id')
    .join('teams', 'teams.id', 'team_sheets.team_id')
    .where('team_sheets.status', 'assigned')
    .where('teams.is_active', true)
    .whereRaw(`(date_trunc('month', sheets.month_year) + interval '1 month 4 days') <= CURRENT_DATE`)
    .select(
      'team_sheets.id as team_sheet_id',
      'team_sheets.team_id',
      'teams.name as team_name',
      'sheets.id as sheet_id',
      'sheets.title as sheet_title',
      'sheets.month_year',
      db.raw(`(date_trunc('month', sheets.month_year) + interval '1 month 4 days')::date as deadline`)
    );
}

function baseEntryJoin(extraLatestColumns) {
  return db('sheet_entries')
    .join('team_sheets', 'team_sheets.sheet_id', 'sheet_entries.sheet_id')
    .join('teams', 'teams.id', 'team_sheets.team_id')
    .join('sheets', 'sheets.id', 'team_sheets.sheet_id')
    .leftJoin(latestTeamResponseSubquery(extraLatestColumns).as('latest_response'), function () {
      this.on('latest_response.team_sheet_id', '=', 'team_sheets.id')
        .andOn('latest_response.original_entry_id', '=', 'sheet_entries.id');
    })
    .where('teams.is_active', true);
}

async function findPatchingOverdueEntries() {
  return baseEntryJoin(['implementation_date'])
    .whereRaw(KE_YES_CLAUSE)
    .whereRaw(NOT_COMPLETED_CLAUSE)
    .whereRaw(IMPLEMENTATION_DATE_PAST_CLAUSE)
    .select(
      ...ENTRY_COLUMNS,
      db.raw('COALESCE(latest_response.implementation_date, sheet_entries.implementation_date) as implementation_date'),
      db.raw(`COALESCE(NULLIF(latest_response.current_status,''), NULLIF(sheet_entries.current_status,''), NULLIF(sheet_entries.status,'')) as effective_status`)
    );
}

// Deliberately does NOT include NOT_COMPLETED_CLAUSE - not part of the
// confirmed rule for this trigger.
async function findCompensatoryIncompleteEntries() {
  return baseEntryJoin(['compensatory_controls_provided', 'compensatory_controls_details', 'estimated_time'])
    .whereRaw(KE_YES_CLAUSE)
    .whereRaw(COMPENSATORY_PROVIDED_YES_CLAUSE)
    .andWhere(function () {
      this.whereRaw(COMPENSATORY_DETAILS_BLANK_CLAUSE).orWhereRaw(ESTIMATED_TIME_BLANK_CLAUSE);
    })
    .select(
      ...ENTRY_COLUMNS,
      db.raw(`NULLIF(latest_response.compensatory_controls_details,'') as compensatory_controls_details`),
      db.raw(`NULLIF(latest_response.estimated_time,'') as estimated_time`)
    );
}

// A user with no email address can't be mailed; without this guard nodemailer
// fails with an opaque error mid-batch. Skipped users are counted so they show
// up in the summary rather than disappearing.
async function loadActiveMembersByTeam(teamIds) {
  const membersByTeam = new Map();
  let skippedNoEmail = 0;

  await Promise.all(teamIds.map(async (teamId) => {
    const members = await db('users')
      .where({ team_id: teamId, is_active: true })
      .select('id', 'username', 'email');

    const mailable = members.filter(m => m.email && String(m.email).trim() !== '');
    skippedNoEmail += members.length - mailable.length;
    membersByTeam.set(teamId, mailable);
  }));

  return { membersByTeam, skippedNoEmail };
}

async function sendDigests(recipients) {
  const results = await Promise.allSettled(
    recipients.map(({ user, sheetOverdue, patchingOverdue, compensatoryIncomplete }) =>
      EmailService.sendReminderDigest(user, { sheetOverdue, patchingOverdue, compensatoryIncomplete })
    )
  );

  const failures = [];
  let emailsSent = 0;

  results.forEach((result, index) => {
    const { user } = recipients[index];
    if (result.status === 'fulfilled' && result.value?.success) {
      emailsSent++;
    } else {
      failures.push({
        userId: user.id,
        email: user.email,
        error: result.status === 'rejected' ? result.reason?.message : result.value?.error
      });
    }
  });

  return { emailsSent, failures };
}

/**
 * Evaluates all three triggers against live data and (unless dryRun) sends at
 * most one consolidated email per affected person. No suppression tracking -
 * re-running resends anything still outstanding, by design; the admin controls
 * cadence by choosing when to run it.
 *
 * @param {Object} options
 * @param {Object} options.triggeredBy - the admin user running this
 * @param {boolean} options.dryRun - when true, compute everything but send nothing
 */
async function runReminderCheck({ triggeredBy, dryRun = false } = {}) {
  const startedAt = Date.now();

  const [sheetOverdueRows, patchingOverdueRows, compensatoryIncompleteRows] = await Promise.all([
    findOverdueSheetAssignments(),
    findPatchingOverdueEntries(),
    findCompensatoryIncompleteEntries()
  ]);

  const teamIds = [...new Set([
    ...sheetOverdueRows.map(r => r.team_id),
    ...patchingOverdueRows.map(r => r.team_id),
    ...compensatoryIncompleteRows.map(r => r.team_id)
  ])];

  const { membersByTeam, skippedNoEmail } = await loadActiveMembersByTeam(teamIds);

  const { recipients, teamsWithNoActiveMembers } = groupIssuesByRecipient({
    sheetOverdueRows,
    patchingOverdueRows,
    compensatoryIncompleteRows,
    membersByTeam
  });

  const { emailsSent, failures } = dryRun
    ? { emailsSent: 0, failures: [] }
    : await sendDigests(recipients);

  const summary = {
    dryRun,
    triggeredBy: triggeredBy?.email || null,
    ranAt: new Date().toISOString(),
    durationMs: Date.now() - startedAt,
    issues: {
      sheetOverdue: {
        teamsFlagged: new Set(sheetOverdueRows.map(r => r.team_id)).size,
        count: sheetOverdueRows.length
      },
      patchingOverdue: { entriesFlagged: patchingOverdueRows.length },
      compensatoryIncomplete: { entriesFlagged: compensatoryIncompleteRows.length }
    },
    recipients: {
      totalEligible: recipients.length,
      emailsSent,
      emailsFailed: failures.length,
      teamsWithNoActiveMembers: teamsWithNoActiveMembers.length,
      skippedNoEmail
    }
  };

  // Dry runs are logged too, tagged, so the trail shows previews as well as
  // real sends - useful when reconstructing "who decided to send what, when".
  logReminderRun({ triggeredBy, summary, failures });

  return {
    ...summary,
    failures,
    // Only the preview needs the full per-person breakdown; a real send
    // already reports counts and the log has the detail.
    preview: dryRun ? recipients.map(summariseRecipient) : undefined
  };
}

module.exports = {
  runReminderCheck,
  findOverdueSheetAssignments,
  findPatchingOverdueEntries,
  findCompensatoryIncompleteEntries
};
