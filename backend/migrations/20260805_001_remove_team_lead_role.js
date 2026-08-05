/**
 * Removes the `team_lead` role entirely - product decision, confirmed: this
 * app will never have a team-leadership tier. The 7 team_lead users are
 * dummy data and are deleted outright, not converted to team_member.
 *
 * Looks the role up by NAME, never by id - seeds/001 del()s and re-inserts
 * `roles`, so ids are environment-specific.
 *
 * Ordering matters: users are deleted BEFORE the role row.
 * `users_role_id_foreign` is ON DELETE SET NULL, so deleting the role first
 * would strand these accounts with role_id = NULL - still able to log in
 * (requireAuth left-joins roles) but failing every permission check, rather
 * than being removed.
 *
 * Three FKs referencing users are NO ACTION in the live database even though
 * the migrations that created them (20241219_003_create_sheet_entries.js,
 * 20241220_001_refactor_sheet_responses.js) declare SET NULL - the deployed
 * constraint drifted from its source file. All three columns are nullable,
 * so they are detached explicitly here rather than relied on to cascade.
 *
 * sheets.uploaded_by is NOT NULL + CASCADE and cannot be detached, only
 * guarded against: deleting an uploader would silently destroy the sheet and
 * every team_sheet/response beneath it. Verified 0 rows at authoring time;
 * the guard stays because a sheet uploaded between now and deploy would
 * otherwise vanish with no warning.
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
const ROLE_NAME = 'team_lead';

// Mirrors seeds/001_default_roles_permissions.js's teamLeadPermissions array
// as it stood before this migration, so down() can restore the same grants.
const LEAD_PERMISSIONS = [
  'read_users', 'read_teams', 'update_teams', 'manage_team_members',
  'read_sheets', 'fill_sheets', 'export_sheet_data', 'filter_sheet_data',
  'view_monthly_summary', 'view_teams'
];

exports.up = async function (knex) {
  const role = await knex('roles').where('name', ROLE_NAME).first();
  if (!role) return; // fresh database built from the updated seed, or already applied

  const users = await knex('users').where('role_id', role.id).select('id', 'username');
  const ids = users.map((u) => u.id);

  if (ids.length > 0) {
    const [{ c }] = await knex('sheets').whereIn('uploaded_by', ids).count('* as c');
    if (Number(c) > 0) {
      throw new Error(
        `Refusing to remove '${ROLE_NAME}': ${c} sheet(s) were uploaded by ` +
        `user(s) ${ids.join(', ')}, and sheets.uploaded_by cascades on delete. ` +
        `Reassign those sheets to an admin user before re-running this migration.`
      );
    }

    // NO-ACTION FKs despite their source migrations declaring SET NULL -
    // detach explicitly rather than let the delete below abort.
    await knex('sheet_entries').whereIn('assigned_to', ids).update({ assigned_to: null });
    await knex('sheet_responses').whereIn('updated_by', ids).update({ updated_by: null });
    if (await knex.schema.hasTable('team_sheet_responses')) {
      await knex('team_sheet_responses').whereIn('submitted_by', ids).update({ submitted_by: null });
    }

    // Genuinely ON DELETE SET NULL, made explicit so this migration doesn't
    // depend on constraint definitions already shown to drift from source.
    await knex('entry_logs').whereIn('user_id', ids).update({ user_id: null });

    // Genuinely ON DELETE CASCADE, made explicit for the same reason and so
    // the row counts are visible in migration output.
    await knex('notifications').whereIn('user_id', ids).del();
    await knex('user_permissions').whereIn('user_id', ids).del();
    if (await knex.schema.hasTable('edited_entries_tracking')) {
      await knex('edited_entries_tracking').whereIn('user_id', ids).del();
    }

    await knex('users').whereIn('id', ids).del();
    console.log(`Removed ${ids.length} ${ROLE_NAME} user(s): ${users.map((u) => u.username).join(', ')}`);
  }

  // role_permissions cascades on role delete; explicit for visibility.
  await knex('role_permissions').where('role_id', role.id).del();
  await knex('roles').where('id', role.id).del();
};

/**
 * Recreates the role and its permission grants. Does NOT restore the 7
 * deleted dummy users or their notifications/log attributions - that data is
 * gone. Restore from a pre-migration pg_dump if it is actually needed.
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = async function (knex) {
  const existing = await knex('roles').where('name', ROLE_NAME).first();
  if (existing) return;

  const [inserted] = await knex('roles')
    .insert({
      name: ROLE_NAME,
      description: 'Team leader with team management permissions',
      is_active: true
    })
    .returning('id');
  const roleId = typeof inserted === 'object' ? inserted.id : inserted;

  const perms = await knex('permissions').whereIn('name', LEAD_PERMISSIONS).select('id');
  if (perms.length > 0) {
    await knex('role_permissions').insert(perms.map((p) => ({ role_id: roleId, permission_id: p.id })));
  }
};
