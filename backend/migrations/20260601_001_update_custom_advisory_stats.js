/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.up = function(knex) {
  return knex.schema.alterTable('custom_advisories', function(table) {
    table.renameColumn('click_count', 'view_count');
    table.integer('download_count').defaultTo(0);
  });
};

/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = function(knex) {
  return knex.schema.alterTable('custom_advisories', function(table) {
    table.renameColumn('view_count', 'click_count');
    table.dropColumn('download_count');
  });
};
