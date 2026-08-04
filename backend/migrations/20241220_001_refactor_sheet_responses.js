/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.up = async function(knex) {
  // `knex.schema.hasColumn()` returns a Promise, and a Promise is always
  // truthy - so the original `if (!knex.schema.hasColumn(...))` guard never
  // fired and original_entry_id was never added here. The dropColumn calls
  // were also unconditional, so on a fresh database (where these columns do
  // not exist yet) this migration aborted the entire chain with
  // 'column "product_name" of relation "sheet_responses" does not exist',
  // making `knex migrate:latest` impossible to run from scratch.
  if (!(await knex.schema.hasColumn('sheet_responses', 'original_entry_id'))) {
    await knex.schema.alterTable('sheet_responses', function(table) {
      table.integer('original_entry_id').unsigned();
      table.foreign('original_entry_id').references('id').inTable('sheet_entries').onDelete('CASCADE');
    });
  }

  // Remove redundant fields that are already in sheet_entries - these are
  // duplicated and should be retrieved via join instead. Dropped one at a
  // time and only if present, so the migration is idempotent.
  //
  // Keep only the fields that teams actually modify:
  // - team_sheet_id, original_entry_id (FK to sheet_entries)
  // - status, current_status, deployed_in_ke
  // - vendor_contacted, vendor_contact_date
  // - patching_est_release_date, implementation_date, estimated_completion_date
  // - compensatory_controls_provided, compensatory_controls_details
  // - estimated_time, comments, updated_by, created_at, updated_at
  const redundant = [
    'product_name', 'vendor_name', 'oem_vendor', 'cve',
    'source', 'risk_level', 'site', 'date'
  ];

  for (const column of redundant) {
    if (await knex.schema.hasColumn('sheet_responses', column)) {
      await knex.schema.alterTable('sheet_responses', function(table) {
        table.dropColumn(column);
      });
    }
  }
};

/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = function(knex) {
  return knex.schema.alterTable('sheet_responses', function(table) {
    // Remove the foreign key
    table.dropForeign(['original_entry_id']);
    table.dropColumn('original_entry_id');
    
    // Add back the redundant fields (for rollback purposes)
    table.string('product_name', 255);
    table.string('vendor_name', 255);
    table.string('oem_vendor', 255);
    table.string('cve', 255);
    table.string('source', 255);
    table.string('risk_level', 255);
    table.string('site', 255);
    table.string('date', 255);
  });
};
