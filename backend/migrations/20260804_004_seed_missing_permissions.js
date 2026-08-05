/**
 * Creates the permission names the routes actually demand but that no seed
 * ever produced, and grants them to the roles the design intends (BUG-008).
 *
 * The routes ask for these; the `permissions` table contained none of them, so
 * they could never be satisfied by any non-admin:
 *   manage_users, manage_teams, view_teams, manage_products,
 *   manage_vendors, manage_roles, manage_permissions, edit_users
 *
 * Combined with the auth.js change that reads role_permissions as well as
 * user_permissions, non-admin roles now actually receive the permissions the
 * seed grants them instead of being silently denied everything. Management
 * capabilities stay admin-only; view_teams matches the `read_teams` grant the
 * seed already gives every role, so teams remain listable by the people who
 * work in them.
 *
 * team_lead is intentionally absent below - removed entirely by
 * 20260805_001_remove_team_lead_role.js. This array is left listing only the
 * roles that still exist; the `if (!rid) continue` guard means it was always
 * tolerant of a missing role, so no other change was needed here.
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
const PERMISSIONS = [
  { name: 'view_teams',         description: 'View team information',            resource: 'teams',       action: 'read',   roles: ['admin', 'team_member'] },
  { name: 'manage_teams',       description: 'Create/update/delete teams',        resource: 'teams',       action: 'manage', roles: ['admin'] },
  { name: 'manage_users',       description: 'Create/update/delete users',        resource: 'users',       action: 'manage', roles: ['admin'] },
  { name: 'edit_users',         description: 'Edit user information',             resource: 'users',       action: 'update', roles: ['admin'] },
  { name: 'manage_products',    description: 'Create/update/delete products',     resource: 'products',    action: 'manage', roles: ['admin'] },
  { name: 'manage_vendors',     description: 'Create/update/delete vendors',      resource: 'vendors',     action: 'manage', roles: ['admin'] },
  { name: 'manage_roles',       description: 'Create/update/delete roles',        resource: 'roles',       action: 'manage', roles: ['admin'] },
  { name: 'manage_permissions', description: 'Create/update/delete permissions',  resource: 'permissions', action: 'manage', roles: ['admin'] }
];

exports.up = async function (knex) {
  const roles = await knex('roles').select('id', 'name');
  const roleId = name => (roles.find(r => r.name === name) || {}).id;

  for (const perm of PERMISSIONS) {
    let existing = await knex('permissions').where('name', perm.name).first();

    if (!existing) {
      const [inserted] = await knex('permissions')
        .insert({
          name: perm.name,
          description: perm.description,
          resource: perm.resource,
          action: perm.action
        })
        .returning('id');
      existing = { id: typeof inserted === 'object' ? inserted.id : inserted };
    }

    for (const roleName of perm.roles) {
      const rid = roleId(roleName);
      if (!rid) continue;

      const link = await knex('role_permissions')
        .where({ role_id: rid, permission_id: existing.id })
        .first();

      if (!link) {
        await knex('role_permissions').insert({ role_id: rid, permission_id: existing.id });
      }
    }
  }
};

/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = async function (knex) {
  const names = PERMISSIONS.map(p => p.name);
  const ids = (await knex('permissions').whereIn('name', names).select('id')).map(r => r.id);
  if (ids.length) {
    await knex('role_permissions').whereIn('permission_id', ids).del();
    await knex('permissions').whereIn('id', ids).del();
  }
};
