const db = require('../src/config/db');
const migration = require('../migrations/20260601_001_update_custom_advisory_stats');

async function run() {
  try {
    const hasCol = await db.schema.hasColumn('custom_advisories', 'download_count');
    if (!hasCol) {
      await migration.up(db);
      console.log('Migration completed');
    } else {
      console.log('Migration already run');
    }
  } catch (err) {
    console.error('Migration failed', err);
  } finally {
    process.exit(0);
  }
}
run();
