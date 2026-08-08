const bcrypt = require('bcrypt');
const db = require('../config/db');

const DEFAULT_RESET_PASSWORD = '123456';

function saltRounds() {
  return parseInt(process.env.BCRYPT_ROUNDS) || 10;
}

class PasswordService {
  /** Self-service password change - requires the caller's current password. */
  static async changeOwnPassword(userId, currentPassword, newPassword) {
    const user = await db('users').select('password_hash').where('id', userId).first();
    if (!user) {
      return { error: 'not_found' };
    }

    const isCurrentPasswordValid = await bcrypt.compare(currentPassword, user.password_hash);
    if (!isCurrentPasswordValid) {
      return { error: 'wrong_password' };
    }

    const newPasswordHash = await bcrypt.hash(newPassword, saltRounds());
    await db('users').where('id', userId).update({ password_hash: newPasswordHash, updated_at: new Date() });
    return { success: true };
  }

  /** Admin resets another user's password back to the shared default. */
  static async resetToDefault(userId) {
    const user = await db('users').select('id', 'username', 'email').where('id', userId).first();
    if (!user) {
      return { error: 'not_found' };
    }

    const defaultPasswordHash = await bcrypt.hash(DEFAULT_RESET_PASSWORD, saltRounds());
    await db('users').where('id', userId).update({ password_hash: defaultPasswordHash, updated_at: new Date() });
    return { success: true, user, defaultPassword: DEFAULT_RESET_PASSWORD };
  }

  /** Admin changes their own password - same shape as changeOwnPassword but re-verifies the admin role. */
  static async changeAdminPassword(adminId, currentPassword, newPassword) {
    const admin = await db('users')
      .select('users.password_hash', 'users.username')
      .join('roles', 'users.role_id', 'roles.id')
      .where('users.id', adminId)
      .where('roles.name', 'admin')
      .first();

    if (!admin) {
      return { error: 'not_found' };
    }

    const isCurrentPasswordValid = await bcrypt.compare(currentPassword, admin.password_hash);
    if (!isCurrentPasswordValid) {
      return { error: 'wrong_password' };
    }

    const newPasswordHash = await bcrypt.hash(newPassword, saltRounds());
    await db('users').where('id', adminId).update({ password_hash: newPasswordHash, updated_at: new Date() });
    return { success: true, username: admin.username };
  }
}

module.exports = PasswordService;
