/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.up = function(knex) {
  return knex.schema.createTable('custom_advisories', function(table) {
    table.increments('id').primary();
    table.string('title').notNullable();
    table.text('exec_summary').notNullable();
    table.string('file_path');
    table.string('url');
    table.text('affected_products');
    table.integer('click_count').defaultTo(0);
    table.timestamps(true, true);
  });
};

/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = function(knex) {
  return knex.schema.dropTableIfExists('custom_advisories');
};
