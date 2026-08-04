/**
 * Reconciles two pieces of schema that exist in the running production/dev
 * database but that no migration ever created or removed. Without this, a
 * database built purely from migrations differs from the real one, so a fresh
 * deployment would migrate "successfully" and then fail at runtime.
 *
 * 1. team_sheet_responses (MISSING from migrations)
 *    models/SheetResponse.js reads and writes this table at :226, :232, :242
 *    and :256, but no migration creates it. Shape below was taken from the
 *    live database (`\d team_sheet_responses`).
 *
 * 2. vendors.email (STILL PRESENT in migrations, dropped in reality)
 *    20241219_003 created it NOT NULL and 20241219_006 kept it, but the live
 *    database has no such column. On a fresh build the NOT NULL column
 *    survives and breaks seeds/005_expand_vendors_products.js, which inserts
 *    vendors by name only.
 *
 * Both operations are guarded, so this is a no-op against a database that is
 * already in the reconciled state.
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.up = async function (knex) {
  if (!(await knex.schema.hasTable('team_sheet_responses'))) {
    await knex.schema.createTable('team_sheet_responses', function (table) {
      table.increments('id').primary();
      table.integer('team_sheet_id').unsigned();
      table.text('response_data');
      table.integer('submitted_by').unsigned();
      table.timestamp('submitted_at', { useTz: true });
      table.timestamps(true, true);

      table.foreign('team_sheet_id').references('id').inTable('team_sheets').onDelete('CASCADE');
      table.foreign('submitted_by').references('id').inTable('users');
    });
  }

  if (await knex.schema.hasColumn('vendors', 'email')) {
    await knex.schema.alterTable('vendors', function (table) {
      table.dropColumn('email');
    });
  }

  // 3. sheet_responses.submitted_by / submitted_at (in migrations, not in reality)
  //    A migration-built database gets submitted_by NOT NULL, but
  //    SheetResponse.initializeTeamResponses() never supplies it, so response
  //    initialisation failed for every team with
  //    'null value in column "submitted_by" ... violates not-null constraint'.
  //    Distribution swallowed that error, so a freshly-deployed system handed
  //    every team an empty sheet - the same silent-empty-sheet failure mode
  //    that a long CVE value caused in production. The live database has
  //    neither column; submission is tracked on team_sheets.
  for (const c of ['submitted_by', 'submitted_at']) {
    if (await knex.schema.hasColumn('sheet_responses', c)) {
      await knex.schema.alterTable('sheet_responses', function (table) {
        table.dropColumn(c);
      });
    }
  }

  // 4. users.site (in reality, not in migrations)
  //    routes/generation.js:79 selects `u.site` when listing entries, so
  //    without it the Generation entry list 500s on a fresh build.
  if (!(await knex.schema.hasColumn('users', 'site'))) {
    await knex.schema.alterTable('users', function (table) {
      table.string('site', 255).nullable();
    });
  }

  // 5. sheets.distributed_to_teams (in reality, not in migrations)
  if (!(await knex.schema.hasColumn('sheets', 'distributed_to_teams'))) {
    await knex.schema.alterTable('sheets', function (table) {
      table.json('distributed_to_teams').nullable();
    });
  }

  // 6. sheet_responses_status_check (in migrations, not in reality)
  //    A migration-built database constrains status to ('draft','submitted'),
  //    but SheetResponse.initializeTeamResponses() seeds every row with 'New'
  //    (entry.status || 'New') and the draft/complete routes write 'New',
  //    'in_progress' and 'completed'. The constraint therefore rejected every
  //    insert on a fresh build - again silently, because distribution catches
  //    and logs the failure - leaving teams with empty sheets. The live
  //    database has no such constraint; all 2254 rows there hold 'New'.
  await knex.raw('ALTER TABLE sheet_responses DROP CONSTRAINT IF EXISTS sheet_responses_status_check');
};

/**
 * Deliberately does not restore vendors.email - it does not exist in the live
 * database, so re-adding it on rollback would reintroduce the drift this
 * migration exists to remove.
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = async function (knex) {
  await knex.schema.dropTableIfExists('team_sheet_responses');
};
