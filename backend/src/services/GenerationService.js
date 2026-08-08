const db = require('../config/db');

// Common vendor name patterns found inside product names, used when neither
// the products table nor sheet_entries.oem_vendor has a vendor on file.
const VENDOR_PATTERNS = {
  'Siemens': ['sinec', 'scalance', 'simatic', 'wincc', 'siplus', 'sitop', 'teamcenter'],
  'Schneider Electric': ['schneider', 'modicon', 'wonderware'],
  'Rockwell Automation': ['controllogix', 'guardlogix', 'compactlogix', 'allen-bradley'],
  'Emerson': ['ovation', 'deltav', 'pacsystem', 'pac system'],
  'Motorola Solutions': ['vigilant', 'motorola'],
  'Johnson Controls': ['johnson controls'],
  'AVEVA': ['aveva'],
  'Westermo': ['westermo'],
  'Fuji Electric': ['fuji electric', 'tellus'],
  'Yokogawa': ['yokogawa', 'fast/tools'],
  'marKoni': ['markoni']
};

function deriveVendorFromProduct(productName) {
  if (!productName) return null;
  const productLower = productName.toLowerCase();
  for (const [vendor, patterns] of Object.entries(VENDOR_PATTERNS)) {
    if (patterns.some(pattern => productLower.includes(pattern))) {
      return vendor;
    }
  }
  return null;
}

function withDerivedVendor(entry) {
  const vendorName = entry.vendor_table_name || entry.oem_vendor || deriveVendorFromProduct(entry.product_name);
  return {
    ...entry,
    oem_vendor: vendorName,
    assigned_to_name: entry.assigned_to_first_name && entry.assigned_to_last_name
      ? `${entry.assigned_to_first_name} ${entry.assigned_to_last_name}`
      : null
  };
}

/** Best-effort audit trail write - entry_logs is allowed to not exist in older environments. */
async function logEntryAction(trx, { entryId, userId, action, details }) {
  await trx('entry_logs')
    .insert({ entry_id: entryId, user_id: userId, action, details, created_at: new Date() })
    .catch(() => console.log('Entry logs table not available'));
}

class GenerationService {
  static async getEntries(currentUserId, { view_mode = 'all_entries', site, status }) {
    let query = db('sheet_entries as se')
      .leftJoin('sheets as s', 'se.sheet_id', 's.id')
      .leftJoin('users as u', 'se.assigned_to', 'u.id')
      .leftJoin('teams as t', 'u.team_id', 't.id')
      .leftJoin('vendors as v', 'se.vendor_id', 'v.id')
      .leftJoin('products as p', 'se.product_id', 'p.id')
      .select(
        'se.*', 's.title as sheet_title', 's.status as sheet_status',
        'u.id as assigned_to_user_id', 'u.first_name as assigned_to_first_name',
        'u.last_name as assigned_to_last_name', 'u.site as assigned_to_site',
        't.name as assigned_to_team_name', 'v.name as vendor_table_name', 'p.name as product_table_name'
      );

    switch (view_mode) {
      case 'my_entries':
        query = query.where('se.assigned_to', currentUserId);
        break;
      case 'team_overview':
        query = query.where('t.name', 'like', '%generation%');
        break;
      // 'all_entries' and 'by_vulnerability' both show the unfiltered set for now.
    }

    if (site && site !== 'all') {
      // se.sites is a jsonb array of site names - match entries where the
      // array contains it.
      query = query.whereRaw('se.sites @> ?::jsonb', [JSON.stringify([site])]);
    }

    if (status && status !== 'all') {
      switch (status) {
        case 'available':
          query = query.whereNull('se.assigned_to');
          break;
        case 'claimed':
          query = query.where('se.assigned_to', currentUserId);
          break;
        case 'assigned':
          query = query.whereNotNull('se.assigned_to').where('se.assigned_to', '!=', currentUserId);
          break;
        case 'pending_patch':
          query = query.where('se.progress_status', 'awaiting_patch');
          break;
        case 'patched':
          query = query.where('se.progress_status', 'patched');
          break;
      }
    }

    const entries = await query.orderBy('se.created_at', 'desc');
    return entries.map(withDerivedVendor);
  }

  // Always claims for the requesting user - a client-supplied user_id here
  // would let any generation-team member assign an entry to an arbitrary
  // other user (impersonation), with no consent or team-membership check.
  static async claimEntry(entryId, claimingUserId) {
    await db.transaction(async (trx) => {
      const originalEntry = await trx('sheet_entries').where('id', entryId).first();
      if (!originalEntry) throw new Error('Entry not found');
      if (originalEntry.assigned_to) throw new Error('Entry is already claimed by another user');

      const user = await trx('users').where('id', claimingUserId).first();
      if (!user) throw new Error('User not found');

      await trx('sheet_entries')
        .where('id', entryId)
        .update({ assigned_to: claimingUserId, assigned_at: new Date(), progress_status: 'investigating', last_updated: new Date() });

      await logEntryAction(trx, {
        entryId, userId: claimingUserId, action: 'claimed',
        details: `Entry claimed by ${user.first_name} ${user.last_name} for site: ${user.site}`
      });
    });
  }

  static async releaseEntry(entryId, userId) {
    await db.transaction(async (trx) => {
      const entry = await trx('sheet_entries').where('id', entryId).where('assigned_to', userId).first();
      if (!entry) throw new Error('Entry not found or not claimed by you');

      await trx('sheet_entries')
        .where('id', entryId)
        .update({ assigned_to: null, assigned_at: null, progress_status: null, progress_notes: null, last_updated: new Date() });

      await logEntryAction(trx, {
        entryId, userId, action: 'released', details: 'Entry released and made available for others to claim'
      });
    });
  }

  static async updateProgress(entryId, userId, payload) {
    const entry = await db('sheet_entries').where('id', entryId).where('assigned_to', userId).first();
    if (!entry) return null;

    const { progress_status, progress_notes, estimated_completion_date, patching_est_release_date, patching_status } = payload;
    const updateData = { last_updated: new Date() };
    if (progress_status) updateData.progress_status = progress_status;
    if (progress_notes) updateData.progress_notes = progress_notes;
    if (estimated_completion_date) updateData.estimated_completion_date = estimated_completion_date;
    if (patching_est_release_date) updateData.patching_est_release_date = patching_est_release_date;
    if (patching_status) updateData.patching_status = patching_status;

    await db('sheet_entries').where('id', entryId).update(updateData);
    await logEntryAction(db, {
      entryId, userId, action: 'progress_updated',
      details: `Progress updated: ${progress_status || 'status unchanged'} - ${progress_notes || 'no notes'}`
    });

    return updateData;
  }

  static async markPatched(entryId, userId, { patch_notes, patch_version, patch_date }) {
    await db.transaction(async (trx) => {
      const entry = await trx('sheet_entries').where('id', entryId).where('assigned_to', userId).first();
      if (!entry) throw new Error('Entry not found or not claimed by you');

      await trx('sheet_entries')
        .where('id', entryId)
        .update({
          progress_status: 'patched',
          patching_status: 'completed',
          patched_date: patch_date || new Date(),
          patch_version,
          patch_notes,
          status: 'completed',
          completed_at: new Date(),
          last_updated: new Date()
        });

      await logEntryAction(trx, {
        entryId, userId, action: 'marked_patched',
        details: `Entry marked as patched and closed. Notes: ${patch_notes || 'No notes provided'}`
      });

      await trx('notifications').insert({
        user_id: null, // Admin notification
        type: 'vulnerability_patched',
        title: 'Vulnerability Patched',
        message: `Entry "${entry.product_name}" has been marked as patched by user.`,
        data: JSON.stringify({ entry_id: entryId, product_name: entry.product_name, cve: entry.cve, patched_by: userId }),
        created_at: new Date()
      }).catch(() => console.log('Notifications table not available'));
    });
  }

  static async getVulnerabilityGroup(vulnerabilityId) {
    const originalEntry = await db('sheet_entries').where('id', vulnerabilityId).first();
    if (!originalEntry) return null;

    const relatedEntries = await db('sheet_entries as se')
      .leftJoin('users as u', 'se.assigned_to', 'u.id')
      .leftJoin('teams as t', 'u.team_id', 't.id')
      .leftJoin('vendors as v', 'se.vendor_id', 'v.id')
      .leftJoin('products as p', 'se.product_id', 'p.id')
      .select(
        'se.*', 'u.first_name as assigned_to_first_name', 'u.last_name as assigned_to_last_name',
        'u.site as assigned_to_site', 't.name as assigned_to_team_name',
        'v.name as vendor_table_name', 'p.name as product_table_name'
      )
      .where(function () {
        if (originalEntry.cve) {
          this.where('se.cve', originalEntry.cve);
        } else {
          this.where('se.product_name', originalEntry.product_name).where('se.oem_vendor', originalEntry.oem_vendor);
        }
      })
      .orderByRaw('se.sites->>0')
      .orderBy('se.assigned_at');

    const groupedBySite = relatedEntries.reduce((acc, entry) => {
      const site = (Array.isArray(entry.sites) && entry.sites[0]) || entry.assigned_to_site || 'Unknown Site';
      if (!acc[site]) acc[site] = [];
      acc[site].push(withDerivedVendor(entry));
      return acc;
    }, {});

    return {
      vulnerability: {
        cve: originalEntry.cve,
        product_name: originalEntry.product_name,
        oem_vendor: originalEntry.oem_vendor || deriveVendorFromProduct(originalEntry.product_name),
        risk_level: originalEntry.risk_level
      },
      total_instances: relatedEntries.length,
      sites: Object.keys(groupedBySite).length,
      entries_by_site: groupedBySite,
      all_entries: relatedEntries.map(withDerivedVendor)
    };
  }
}

module.exports = GenerationService;
