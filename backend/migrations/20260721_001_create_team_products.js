/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.up = function(knex) {
  return knex.schema.createTable('team_products', function(table) {
    table.increments('id').primary();
    table.integer('team_id').unsigned().notNullable();
    table.integer('product_id').unsigned().notNullable();
    table.timestamps(true, true);

    table.foreign('team_id').references('id').inTable('teams').onDelete('CASCADE');
    table.foreign('product_id').references('id').inTable('products').onDelete('CASCADE');
    table.unique(['team_id', 'product_id']);
  });
};

/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = function(knex) {
  return knex.schema.dropTableIfExists('team_products');
};
