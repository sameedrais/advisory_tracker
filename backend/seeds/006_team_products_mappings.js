/**
 * Maps company products to the teams that own/use them (team_products).
 * Covers both the existing operational teams (Distribution/Transmission/
 * Generation, for their OT equipment) and the new Cyber Security/Networking/
 * IT/SCADA-OT teams (per user's "Both" decision). Deliberately
 * many-to-many for products like FortiGate/IP Camera firmware that matter
 * to more than one team. Safe to re-run (onConflict ignore on the unique
 * (team_id, product_id) pair created by the team_products migration).
 * Run individually: npx knex seed:run --specific=006_team_products_mappings.js
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.seed = async function (knex) {
  const teams = await knex('teams').select('id', 'name');
  const teamIdByName = Object.fromEntries(teams.map((t) => [t.name, t.id]));

  const products = await knex('products').select('id', 'name');
  const productIdByName = Object.fromEntries(products.map((p) => [p.name, p.id]));

  const mappings = {
    'Distribution': [
      'MV Switchgear Panel',
      'Smart Meter System',
      'Underground Cable 11kV',
      'Milesight IoT Camera/Gateway'
    ],
    'Transmission': [
      'Power Transformer 33/11kV',
      'Protection Relay System',
      'SICAM PAS/PQS',
      'Allen-Bradley ControlLogix'
    ],
    'Generation': [
      'Gas Turbine Generator',
      'SCADA Control System',
      'Ability Symphony Plus',
      'Energy Management Software'
    ],
    'SCADA/OT': [
      'SCADA Control System',
      'Ability Symphony Plus',
      'AC800M Product line (System 800xA)',
      'Modicon PLC',
      'FactoryTalk View',
      'IP Camera/DVR Firmware'
    ],
    'Networking': [
      'Cisco IOS XE Switches',
      'Cisco ASA Firewall',
      'Junos OS Router/Switch',
      'FortiGate Firewall'
    ],
    'Cyber Security': [
      'FortiGate Firewall',
      'FortiManager',
      'PAN-OS Firewall',
      'Active Directory',
      'IP Camera/DVR Firmware',
      'Milesight IoT Camera/Gateway'
    ],
    'IT': [
      'Windows Server',
      'Microsoft Exchange Server',
      'vCenter Server',
      'ESXi Hypervisor'
    ]
  };

  const rows = [];
  for (const [teamName, productNames] of Object.entries(mappings)) {
    const teamId = teamIdByName[teamName];
    if (!teamId) continue;
    for (const productName of productNames) {
      const productId = productIdByName[productName];
      if (!productId) continue;
      rows.push({ team_id: teamId, product_id: productId });
    }
  }

  if (rows.length > 0) {
    await knex('team_products').insert(rows).onConflict(['team_id', 'product_id']).ignore();
  }
};
