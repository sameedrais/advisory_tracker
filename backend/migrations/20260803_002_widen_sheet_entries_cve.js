/**
 * The `cve` column was varchar(2000). Some CISA advisories bundle 100+ CVE
 * ids into one cell (observed: a 5629-character value), which blew past the
 * limit and made the entire batch INSERT for that sheet's upload fail -
 * silently, since the caller (SheetService.createMonthlySheet) swallowed the
 * error - leaving a sheet marked "distributed" with zero actual entries.
 * Widening to unbounded text removes the ceiling; every other free-text
 * column on this table (comments, technical_specs, ...) is already `text`.
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.up = function(knex) {
  return knex.schema.alterTable('sheet_entries', (table) => {
    table.text('cve').alter();
  });
};

/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = function(knex) {
  return knex.schema.alterTable('sheet_entries', (table) => {
    table.string('cve', 2000).alter();
  });
};
