exports.up = function(knex) {
  // Historical no-op: this filename was superseded by a renumbered migration.
  // Restored only to satisfy knex_migrations history integrity (see reconcile_migration_history.js).
  return Promise.resolve();
};

exports.down = function(knex) {
  return Promise.resolve();
};
