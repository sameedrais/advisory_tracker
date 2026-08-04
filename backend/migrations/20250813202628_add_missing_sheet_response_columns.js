/**
 * Migration to add missing columns to sheet_responses table
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.up = async function(knex) {
  // Previously this added all 14 columns in one unconditional ALTER, so on a
  // fresh database - where 20241220_001 has already created original_entry_id
  // - the whole statement aborted with 'column "original_entry_id" ... already
  // exists', breaking `knex migrate:latest` from scratch. Each column is now
  // added only if missing. The down() below was already written defensively;
  // up() simply never matched it.
  const columns = [
    ['original_entry_id',               (t) => t.integer('original_entry_id').unsigned()],
    ['current_status',                  (t) => t.string('current_status', 255)],
    ['deployed_in_ke',                  (t) => t.string('deployed_in_ke', 255)],
    ['vendor_contacted',                (t) => t.text('vendor_contacted').defaultTo('N')],
    ['vendor_contact_date',             (t) => t.date('vendor_contact_date')],
    ['patching_est_release_date',       (t) => t.date('patching_est_release_date')],
    ['implementation_date',             (t) => t.date('implementation_date')],
    ['estimated_completion_date',       (t) => t.date('estimated_completion_date')],
    ['compensatory_controls_provided',  (t) => t.text('compensatory_controls_provided').defaultTo('N')],
    ['compensatory_controls_details',   (t) => t.string('compensatory_controls_details', 255)],
    ['estimated_time',                  (t) => t.string('estimated_time', 255)],
    ['comments',                        (t) => t.text('comments')],
    ['updated_by',                      (t) => t.integer('updated_by').unsigned()],
    ['site',                            (t) => t.string('site', 255)]
  ];

  const added = [];
  for (const [name, build] of columns) {
    if (!(await knex.schema.hasColumn('sheet_responses', name))) {
      await knex.schema.alterTable('sheet_responses', build);
      added.push(name);
    }
  }

  // Add foreign keys only for columns this migration actually created, so we
  // don't duplicate a constraint another migration already established.
  if (added.includes('original_entry_id')) {
    await knex.schema.alterTable('sheet_responses', function(table) {
      table.foreign('original_entry_id').references('id').inTable('sheet_entries').onDelete('CASCADE');
    });
  }
  if (added.includes('updated_by')) {
    await knex.schema.alterTable('sheet_responses', function(table) {
      table.foreign('updated_by').references('id').inTable('users').onDelete('SET NULL');
    });
  }
};

/**
 * @param { import("knex").Knex } knex
 * @returns { Promise<void> }
 */
exports.down = function(knex) {
  return knex.schema.alterTable('sheet_responses', function(table) {
    // Remove the added columns
    return knex.schema.hasColumn('sheet_responses', 'original_entry_id').then(function(exists) {
      if (exists) {
        table.dropForeign(['original_entry_id']);
        table.dropColumn('original_entry_id');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'updated_by');
    }).then(function(exists) {
      if (exists) {
        table.dropForeign(['updated_by']);
        table.dropColumn('updated_by');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'current_status');
    }).then(function(exists) {
      if (exists) {
        table.dropColumn('current_status');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'deployed_in_ke');
    }).then(function(exists) {
      if (exists) {
        table.dropColumn('deployed_in_ke');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'vendor_contacted');
    }).then(function(exists) {
      if (exists) {
        table.dropColumn('vendor_contacted');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'vendor_contact_date');
    }).then(function(exists) {
      if (exists) {
        table.dropColumn('vendor_contact_date');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'patching_est_release_date');
    }).then(function(exists) {
      if (exists) {
        table.dropColumn('patching_est_release_date');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'implementation_date');
    }).then(function(exists) {
      if (exists) {
        table.dropColumn('implementation_date');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'estimated_completion_date');
    }).then(function(exists) {
      if (exists) {
        table.dropColumn('estimated_completion_date');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'compensatory_controls_provided');
    }).then(function(exists) {
      if (exists) {
        table.dropColumn('compensatory_controls_provided');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'compensatory_controls_details');
    }).then(function(exists) {
      if (exists) {
        table.dropColumn('compensatory_controls_details');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'estimated_time');
    }).then(function(exists) {
      if (exists) {
        table.dropColumn('estimated_time');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'comments');
    }).then(function(exists) {
      if (exists) {
        table.dropColumn('comments');
      }
    }).then(function() {
      return knex.schema.hasColumn('sheet_responses', 'site');
    }).then(function(exists) {
      if (exists) {
        table.dropColumn('site');
      }
    });
  });
};
