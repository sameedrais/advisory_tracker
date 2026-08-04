/**
 * Repairs two sets of columns that application code writes to but that no
 * migration ever created. Both faults are invisible until a user reaches the
 * end of a workflow, which is why they survived in production.
 *
 * 1. sheet_responses.completion_notes / patch_applied_date  (BUG-001)
 *    routes/team-responses.js writes these at :542-543 and :565-566, so both
 *    submit endpoints - PUT /responses/:id/complete and
 *    PUT /sheets/:sheetId/complete - fail with
 *    'column "completion_notes" of relation "sheet_responses" does not exist'.
 *    Evidence this never worked: 0 of 49 team_sheets rows had ever reached
 *    status 'completed', and none had completed_at set.
 *
 * 2. sheet_entries generation-workflow columns  (BUG-002)
 *    20250801_add_generation_workflow_support.js was committed as 0 bytes but
 *    still recorded in knex_migrations (batch 22) on existing databases, so
 *    simply filling that file in does not repair them. Re-applied here.
 *
 * Every change is guarded with hasColumn, so this is safe to run on a fresh
 * database (where the repaired 20250801 migration already added the
 * sheet_entries columns) and on an existing one (where it did not).
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.up = async function (knex) {
  const add = async (table, column, build) => {
    if (!(await knex.schema.hasColumn(table, column))) {
      await knex.schema.alterTable(table, build);
    }
  };

  // --- 1. sheet_responses: submit/complete support ---
  await add('sheet_responses', 'completion_notes', (t) =>
    t.text('completion_notes').nullable()
  );
  await add('sheet_responses', 'patch_applied_date', (t) =>
    t.date('patch_applied_date').nullable()
  );

  // --- 2. sheet_entries: generation workflow ---
  await add('sheet_entries', 'assigned_at', (t) =>
    t.timestamp('assigned_at', { useTz: true }).nullable()
  );
  await add('sheet_entries', 'progress_status', (t) =>
    t.string('progress_status', 50).nullable()
  );
  await add('sheet_entries', 'progress_notes', (t) => t.text('progress_notes').nullable());
  await add('sheet_entries', 'patching_status', (t) =>
    t.string('patching_status', 50).nullable()
  );
  await add('sheet_entries', 'patched_date', (t) =>
    t.timestamp('patched_date', { useTz: true }).nullable()
  );
  await add('sheet_entries', 'patch_version', (t) =>
    t.string('patch_version', 255).nullable()
  );
  await add('sheet_entries', 'patch_notes', (t) => t.text('patch_notes').nullable());
  await add('sheet_entries', 'last_updated', (t) =>
    t.timestamp('last_updated', { useTz: true }).nullable()
  );

  const hasIndex = await knex.raw(
    "select 1 from pg_indexes where tablename = 'sheet_entries' and indexname = 'idx_sheet_entries_assigned_to'"
  );
  if (hasIndex.rows.length === 0) {
    await knex.schema.alterTable('sheet_entries', (t) => {
      t.index(['assigned_to'], 'idx_sheet_entries_assigned_to');
    });
  }
};

/**
 * Only drops the sheet_responses columns. The sheet_entries columns are owned
 * by 20250801_add_generation_workflow_support.js and are dropped by its down().
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = async function (knex) {
  for (const c of ['patch_applied_date', 'completion_notes']) {
    if (await knex.schema.hasColumn('sheet_responses', c)) {
      await knex.schema.alterTable('sheet_responses', (t) => t.dropColumn(c));
    }
  }
};
