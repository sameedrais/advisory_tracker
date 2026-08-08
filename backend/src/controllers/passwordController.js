const PasswordService = require('../services/PasswordService');

const passwordController = {
  async changeOwnPassword(req, res) {
    try {
      const { currentPassword, newPassword } = req.body;

      if (!currentPassword || !newPassword) {
        return res.status(400).json({ error: 'Current password and new password are required' });
      }
      if (newPassword.length < 6) {
        return res.status(400).json({ error: 'New password must be at least 6 characters long' });
      }

      const result = await PasswordService.changeOwnPassword(req.user.id, currentPassword, newPassword);
      if (result.error === 'not_found') {
        return res.status(404).json({ error: 'User not found' });
      }
      if (result.error === 'wrong_password') {
        return res.status(400).json({ error: 'Current password is incorrect' });
      }

      res.json({ message: 'Password changed successfully' });
    } catch (error) {
      console.error('Error changing password:', error);
      res.status(500).json({ error: 'Failed to change password' });
    }
  },

  async resetUserPassword(req, res) {
    try {
      const { userId } = req.params;
      if (!userId || isNaN(userId)) {
        return res.status(400).json({ error: 'Valid user ID is required' });
      }

      const result = await PasswordService.resetToDefault(userId);
      if (result.error === 'not_found') {
        return res.status(404).json({ error: 'User not found' });
      }

      console.log(`Admin ${req.user.username} reset password for user ${result.user.username}`);
      res.json({
        message: `Password reset successfully for user: ${result.user.username}`,
        defaultPassword: result.defaultPassword
      });
    } catch (error) {
      console.error('Error resetting password:', error);
      res.status(500).json({ error: 'Failed to reset password' });
    }
  },

  async changeAdminPassword(req, res) {
    try {
      const { currentPassword, newPassword } = req.body;

      if (!currentPassword || !newPassword) {
        return res.status(400).json({ error: 'Current password and new password are required' });
      }
      if (newPassword.length < 8) {
        return res.status(400).json({ error: 'Admin password must be at least 8 characters long' });
      }

      const result = await PasswordService.changeAdminPassword(req.user.id, currentPassword, newPassword);
      if (result.error === 'not_found') {
        return res.status(404).json({ error: 'Admin user not found' });
      }
      if (result.error === 'wrong_password') {
        return res.status(400).json({ error: 'Current password is incorrect' });
      }

      console.log(`Admin ${result.username} changed their password`);
      res.json({ message: 'Admin password changed successfully' });
    } catch (error) {
      console.error('Error changing admin password:', error);
      res.status(500).json({ error: 'Failed to change admin password' });
    }
  }
};

module.exports = passwordController;
