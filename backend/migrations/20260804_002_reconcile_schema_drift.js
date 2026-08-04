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
