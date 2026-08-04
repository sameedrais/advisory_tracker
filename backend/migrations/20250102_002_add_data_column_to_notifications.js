// 20241219_015_create_notifications_table.js already creates the table with a
// jsonb `data` column, so on a fresh database this migration aborted the whole
// chain with 'column "data" of relation "notifications" already exists'.
// Guarded so it is a no-op where the column is already present, while still
// adding it on older databases whose create-table predated it.
exports.up = async function(knex) {
  if (!(await knex.schema.hasColumn('notifications', 'data'))) {
    await knex.schema.alterTable('notifications', function(table) {
      table.jsonb('data'); // Add data column for additional notification data
    });
  }
};

exports.down = async function(knex) {
  if (await knex.schema.hasColumn('notifications', 'data')) {
    await knex.schema.alterTable('notifications', function(table) {
      table.dropColumn('data');
    });
  }
};
