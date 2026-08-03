/**
 * Adds a `sites` JSONB column (array of site name strings) to sheet_entries
 * and sheet_responses, replacing the single-value `site` string so a team
 * can record deployment across multiple sites. Existing `site` values are
 * backfilled into `sites` as a one-element array; the legacy `site` column
 * is left in place (not dropped) so no historical data is lost, but is no
 * longer read or written by application code after this migration.
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.up = async function(knex) {
  if (!(await knex.schema.hasColumn('sheet_entries', 'sites'))) {
    await knex.schema.alterTable('sheet_entries', function(table) {
      table.jsonb('sites').defaultTo('[]');
    });
  }
  if (!(await knex.schema.hasColumn('sheet_responses', 'sites'))) {
    await knex.schema.alterTable('sheet_responses', function(table) {
      table.jsonb('sites').defaultTo('[]');
    });
  }

  // 'N/A' was the sentinel the old UI wrote into `site` whenever "Deployed
  // in KE" was No - it means "not applicable", not an actual site name, so
  // it's excluded here rather than backfilled as a real site value.
  await knex.raw(`
    UPDATE sheet_entries
    SET sites = CASE
      WHEN site IS NOT NULL AND btrim(site) <> '' AND lower(btrim(site)) <> 'n/a' THEN to_jsonb(ARRAY[btrim(site)])
      ELSE '[]'::jsonb
    END
    WHERE sites IS NULL OR sites = '[]'::jsonb
  `);

  await knex.raw(`
    UPDATE sheet_responses
    SET sites = CASE
      WHEN site IS NOT NULL AND btrim(site) <> '' AND lower(btrim(site)) <> 'n/a' THEN to_jsonb(ARRAY[btrim(site)])
      ELSE '[]'::jsonb
    END
    WHERE sites IS NULL OR sites = '[]'::jsonb
  `);
};

/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = async function(knex) {
  if (await knex.schema.hasColumn('sheet_entries', 'sites')) {
    await knex.schema.alterTable('sheet_entries', function(table) {
      table.dropColumn('sites');
    });
  }
  if (await knex.schema.hasColumn('sheet_responses', 'sites')) {
    await knex.schema.alterTable('sheet_responses', function(table) {
      table.dropColumn('sites');
    });
  }
};
