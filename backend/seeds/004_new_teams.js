/**
 * Adds Cyber Security / Networking / IT / SCADA-OT teams alongside the
 * existing Distribution/Transmission/Generation teams. Deliberately does
 * NOT call .del() first (unlike 002_default_teams.js) so this is safe to
 * run against a live database with real teams/users/sheets already attached.
 * Run individually: npx knex seed:run --specific=004_new_teams.js
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.seed = async function(knex) {
  await knex('teams')
    .insert([
      { name: 'Cyber Security', description: 'Cybersecurity governance and IT/OT security incident response', is_active: true },
      { name: 'Networking', description: 'Enterprise and OT network infrastructure', is_active: true },
      { name: 'IT', description: 'Enterprise IT systems and applications', is_active: true },
      { name: 'SCADA/OT', description: 'SCADA/DCS and industrial control systems ownership', is_active: true }
    ])
    .onConflict('name')
    .ignore();
};
