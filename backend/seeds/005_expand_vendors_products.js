/**
 * Expands the vendor/product catalog from 5 vendors / 8 generic products to
 * a realistic set covering both OT/ICS equipment (for the power-operations
 * teams) and enterprise IT/network/security products (for the new IT /
 * Networking / Cyber Security / SCADA-OT teams). Product names for ABB are
 * deliberately exact matches for real CISA advisories already in
 * sheet_entries ("Ability Symphony Plus", "AC800M Product line (System
 * 800xA)") so the product-matching backfill has real, provable matches.
 *
 * `vendors.name` has no unique constraint, and `products` has no unique
 * constraint on (name, vendor_id) either, so this uses manual
 * exists-then-insert lookups instead of onConflict — safe to re-run.
 * Run individually: npx knex seed:run --specific=005_expand_vendors_products.js
 *
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.seed = async function (knex) {
  const vendorNames = [
    'ABB',
    'Siemens',
    'Schneider Electric',
    'Rockwell Automation',
    'Milesight',
    'Hangzhou Xiongmai Technology',
    'Cisco',
    'Fortinet',
    'Microsoft',
    'VMware',
    'Palo Alto Networks',
    'Juniper Networks'
  ];

  const vendorIdByName = {};
  for (const name of vendorNames) {
    let vendor = await knex('vendors').where({ name }).first();
    if (!vendor) {
      [vendor] = await knex('vendors').insert({ name }).returning(['id', 'name']);
    }
    vendorIdByName[name] = vendor.id;
  }

  const productsByVendor = {
    'ABB': ['Ability Symphony Plus', 'AC800M Product line (System 800xA)'],
    'Siemens': ['SIMATIC S7-1200/1500 PLC', 'SICAM PAS/PQS', 'SINEC NMS'],
    'Schneider Electric': ['EcoStruxure Power SCADA', 'Modicon PLC'],
    'Rockwell Automation': ['Allen-Bradley ControlLogix', 'FactoryTalk View'],
    'Milesight': ['Milesight IoT Camera/Gateway'],
    'Hangzhou Xiongmai Technology': ['IP Camera/DVR Firmware'],
    'Cisco': ['Cisco IOS XE Switches', 'Cisco ASA Firewall'],
    'Fortinet': ['FortiGate Firewall', 'FortiManager'],
    'Microsoft': ['Windows Server', 'Microsoft Exchange Server', 'Active Directory'],
    'VMware': ['vCenter Server', 'ESXi Hypervisor'],
    'Palo Alto Networks': ['PAN-OS Firewall'],
    'Juniper Networks': ['Junos OS Router/Switch']
  };

  for (const [vendorName, productNames] of Object.entries(productsByVendor)) {
    const vendorId = vendorIdByName[vendorName];
    for (const name of productNames) {
      const existing = await knex('products').where({ name, vendor_id: vendorId }).first();
      if (!existing) {
        await knex('products').insert({ name, vendor_id: vendorId });
      }
    }
  }
};
