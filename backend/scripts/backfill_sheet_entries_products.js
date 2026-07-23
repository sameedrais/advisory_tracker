/**
 * One-time backfill: resolves product_id/vendor_id on existing sheet_entries
 * rows (currently NULL for all rows ingested before the product catalog was
 * expanded) using SheetEntryService.findMatchingProduct's vendor-scoped ILIKE
 * matching against product_name/oem_vendor. Idempotent - only touches rows
 * where product_id IS NULL. Run after seeds 004/005/006 are loaded, or it
 * will match nothing against the sparse original catalog.
 */
const path = require('path');
const db = require(path.join(__dirname, '..', 'src', 'config', 'db'));
const SheetEntryService = require(path.join(__dirname, '..', 'src', 'services', 'SheetEntryService'));

async function run() {
  const rows = await db('sheet_entries')
    .whereNull('product_id')
    .select('id', 'product_name', 'oem_vendor');

  let matched = 0;
  for (const row of rows) {
    if (!row.product_name) continue;
    const product = await SheetEntryService.findMatchingProduct(row.product_name, row.oem_vendor);
    if (product) {
      await db('sheet_entries')
        .where('id', row.id)
        .update({ product_id: product.id, vendor_id: product.vendor_id });
      matched++;
      console.log(`Matched entry ${row.id}: "${row.product_name}" (${row.oem_vendor}) -> product #${product.id} "${product.name}"`);
    }
  }

  console.log(`\nBackfill complete: ${matched}/${rows.length} entries matched.`);
  process.exit(0);
}

run().catch((err) => {
  console.error('Backfill FAILED:', err);
  process.exit(1);
});
