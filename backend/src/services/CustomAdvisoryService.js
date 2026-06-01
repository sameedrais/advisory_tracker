const db = require('../config/db');

class CustomAdvisoryService {
  async getAllAdvisories() {
    return db('custom_advisories')
      .select('*')
      .orderBy('created_at', 'desc');
  }

  async getAdvisoryById(id) {
    return db('custom_advisories')
      .where({ id })
      .first();
  }

  async createAdvisory(advisoryData) {
    const [newAdvisory] = await db('custom_advisories')
      .insert(advisoryData)
      .returning('*');
    return newAdvisory;
  }

  async updateAdvisory(id, updateData) {
    updateData.updated_at = db.fn.now();
    const [updated] = await db('custom_advisories')
      .where({ id })
      .update(updateData)
      .returning('*');
    return updated;
  }

  async incrementViewCount(id) {
    const [updated] = await db('custom_advisories')
      .where({ id })
      .increment('view_count', 1)
      .returning('*');
    return updated;
  }

  async incrementDownloadCount(id) {
    const [updated] = await db('custom_advisories')
      .where({ id })
      .increment('download_count', 1)
      .returning('*');
    return updated;
  }

  async deleteAdvisory(id) {
    return db('custom_advisories')
      .where({ id })
      .del();
  }
}

module.exports = new CustomAdvisoryService();
