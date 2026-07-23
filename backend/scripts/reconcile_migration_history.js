/**
 * One-time repair for a desynced knex_migrations table.
 *
 * Background: several migration files were renamed/renumbered on disk at some
 * point without updating knex_migrations, and 14 legacy filenames referenced
 * in knex_migrations no longer exist on disk (fixed separately by restoring
 * no-op stub files with those exact names). That made `knex migrate:list`
 * work again, but 11 of the 22 now-"pending" files under their *current*
 * names would attempt to (re)create tables/columns that already exist under
 * the old names, and would fail. This script marks those 11 as applied
 * (batch 22) WITHOUT running them, after re-verifying live schema state for
 * each so nothing is marked applied unless its target state genuinely
 * already exists. Run once, then run `npm run migrate` for the real
 * remaining pending migrations.
 */
const path = require('path');
const knexConfig = require(path.join(__dirname, '..', 'src', 'config', 'knexfile')).development;
const knex = require('knex')(knexConfig);

const RECONCILE = [
  {
    name: '20241219_003_create_sheet_entries.js',
    check: async () => knex.schema.hasTable('sheet_entries'),
  },
  {
    name: '20241219_006_simplify_vendors_products.js',
    check: async () => {
      const vendorsSlim = !(await knex.schema.hasColumn('vendors', 'company'));
      const productsSlim = !(await knex.schema.hasColumn('products', 'code'));
      return vendorsSlim && productsSlim;
    },
  },
  {
    name: '20241219_015_create_notifications_table.js',
    check: async () => knex.schema.hasTable('notifications'),
  },
  {
    name: '20241219_016_fix_team_sheets.js',
    check: async () => knex.schema.hasColumn('team_sheets', 'assigned_by'),
  },
  {
    name: '20241220_001_refactor_sheet_responses.js',
    check: async () => {
      const hasOriginalEntryId = await knex.schema.hasColumn('sheet_responses', 'original_entry_id');
      const droppedRedundant = !(await knex.schema.hasColumn('sheet_responses', 'product_name'));
      return hasOriginalEntryId && droppedRedundant;
    },
  },
  {
    name: '20250102_002_add_data_column_to_notifications.js',
    check: async () => knex.schema.hasColumn('notifications', 'data'),
  },
  {
    name: '20250801_create_edited_entries_tracking.js',
    check: async () => knex.schema.hasTable('edited_entries_tracking'),
  },
  {
    name: '20250813202628_add_missing_sheet_response_columns.js',
    check: async () => knex.schema.hasColumn('sheet_responses', 'current_status'),
  },
  {
    name: '20250814_drop_file_type_column.js',
    check: async () => !(await knex.schema.hasColumn('sheets', 'file_type')),
  },
  {
    // Empty stub file (no exports.up body) - nothing to verify, safe to mark
    // applied rather than let knex execute an empty migration function.
    name: '20250801_add_generation_workflow_support.js',
    check: async () => true,
  },
  {
    // Empty stub file (no exports.up body) - same as above.
    name: '20260511115136_create_custom_advisories.js',
    check: async () => true,
  },
];

async function run() {
  const existingNames = new Set(
    (await knex('knex_migrations').select('name')).map((r) => r.name)
  );

  const toInsert = [];
  for (const item of RECONCILE) {
    if (existingNames.has(item.name)) {
      console.log(`SKIP (already recorded): ${item.name}`);
      continue;
    }
    const ok = await item.check();
    if (!ok) {
      throw new Error(
        `Refusing to reconcile "${item.name}": live schema does not match the expected already-applied state. Aborting without changes.`
      );
    }
    toInsert.push({ name: item.name, batch: 22, migration_time: new Date() });
    console.log(`OK, will mark applied: ${item.name}`);
  }

  if (toInsert.length === 0) {
    console.log('Nothing to reconcile.');
    process.exit(0);
  }

  await knex.transaction(async (trx) => {
    await trx('knex_migrations').insert(toInsert);
  });

  console.log(`Reconciled ${toInsert.length} migration(s) into batch 22.`);
  process.exit(0);
}

run().catch((err) => {
  console.error('Reconciliation FAILED:', err.message);
  process.exit(1);
});
