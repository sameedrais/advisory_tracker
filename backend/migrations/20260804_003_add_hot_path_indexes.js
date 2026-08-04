/**
 * Adds the two indexes the application's hottest lookups were missing, and
 * cleans up notifications left behind by deleted users.
 *
 * BUG-014
 *   sheet_entries.sheet_id had no index at all, despite being the single most
 *   common predicate in the app (distribution, team views, exports,
 *   dashboards all filter on it).
 *   team_sheets has a composite unique on (sheet_id, team_id) whose leading
 *   column is sheet_id, so the `where team_id = ?` lookups performed by every
 *   inline authorisation check in routes/sheetEntries.js could not use it.
 *   (sheet_responses.team_sheet_id is already covered as the leading column of
 *   its own composite unique, so it is deliberately left alone.)
 *
 * BUG-015
 *   25 notifications referenced users that no longer exist. The FK allowed the
 *   parent row to disappear without cascading, so unread counts could surface
 *   rows belonging to nobody and the table grew unbounded.
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.up = async function (knex) {
  await knex.raw('CREATE INDEX IF NOT EXISTS idx_sheet_entries_sheet_id ON sheet_entries (sheet_id)');
  await knex.raw('CREATE INDEX IF NOT EXISTS idx_team_sheets_team_id ON team_sheets (team_id)');

  // Remove orphans before tightening the constraint, otherwise the FK cannot
  // be validated.
  const deleted = await knex('notifications')
    .whereNotIn('user_id', knex('users').select('id'))
    .del();
  if (deleted > 0) {
    console.log(`Removed ${deleted} orphan notification(s) referencing deleted users`);
  }

  const fk = await knex.raw(`
    select con.conname
      from pg_constraint con
      join pg_class rel on rel.oid = con.conrelid
     where con.contype = 'f'
       and rel.relname = 'notifications'
       and pg_get_constraintdef(con.oid) like '%REFERENCES users(id)%'
  `);

  for (const row of fk.rows) {
    await knex.raw(`ALTER TABLE notifications DROP CONSTRAINT "${row.conname}"`);
  }

  await knex.raw(`
    ALTER TABLE notifications
      ADD CONSTRAINT notifications_user_id_foreign
      FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
  `);
};

/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = async function (knex) {
  await knex.raw('DROP INDEX IF EXISTS idx_sheet_entries_sheet_id');
  await knex.raw('DROP INDEX IF EXISTS idx_team_sheets_team_id');
  await knex.raw('ALTER TABLE notifications DROP CONSTRAINT IF EXISTS notifications_user_id_foreign');
  await knex.raw(`
    ALTER TABLE notifications
      ADD CONSTRAINT notifications_user_id_foreign
      FOREIGN KEY (user_id) REFERENCES users(id)
  `);
};
