/**
 * This file was committed as 0 bytes. Knex validates every migration in the
 * directory up front, so its presence made `knex migrate:latest` fail on any
 * fresh database with "must have both an up and down function" - nothing ran
 * at all. It also meant the Generation team workflow columns were never
 * created, so every write endpoint in routes/generation.js (claim, release,
 * progress, mark-patched) failed with "column ... does not exist".
 *
 * Column set derived from routes/generation.js:
 *   :191-194  claim         -> assigned_at, progress_status, last_updated
 *   :243-247  release       -> progress_notes
 *   :300-304  progress      -> patching_status
 *   :356-363  mark-patched  -> patched_date, patch_version, patch_notes
 *
 * Guarded with hasColumn so it is safe on databases that already recorded
 * this migration as applied while it was empty (see the companion migration
 * 20260804_001_add_missing_workflow_columns.js, which repairs those).
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.up = async function (knex) {
  const add = async (column, build) => {
    if (!(await knex.schema.hasColumn('sheet_entries', column))) {
      await knex.schema.alterTable('sheet_entries', build);
    }
  };

  await add('assigned_at', (t) => t.timestamp('assigned_at', { useTz: true }).nullable());
  await add('progress_status', (t) => t.string('progress_status', 50).nullable());
  await add('progress_notes', (t) => t.text('progress_notes').nullable());
  await add('patching_status', (t) => t.string('patching_status', 50).nullable());
  await add('patched_date', (t) => t.timestamp('patched_date', { useTz: true }).nullable());
  await add('patch_version', (t) => t.string('patch_version', 255).nullable());
  await add('patch_notes', (t) => t.text('patch_notes').nullable());
  await add('last_updated', (t) => t.timestamp('last_updated', { useTz: true }).nullable());

  // Generation's entry list filters on assigned_to and orders by assigned_at.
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
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = async function (knex) {
  const drop = async (column) => {
    if (await knex.schema.hasColumn('sheet_entries', column)) {
      await knex.schema.alterTable('sheet_entries', (t) => t.dropColumn(column));
    }
  };

  await knex.schema
    .alterTable('sheet_entries', (t) => t.dropIndex(['assigned_to'], 'idx_sheet_entries_assigned_to'))
    .catch(() => {});

  for (const c of [
    'last_updated',
    'patch_notes',
    'patch_version',
    'patched_date',
    'patching_status',
    'progress_notes',
    'progress_status',
    'assigned_at'
  ]) {
    await drop(c);
  }
};
