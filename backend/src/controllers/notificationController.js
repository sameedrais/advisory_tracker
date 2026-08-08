const db = require('../config/db');
const NotificationService = require('../services/NotificationService');
const { checkImplementationDates } = require('../../scripts/implementation_reminder');

const notificationController = {
  async getNotifications(req, res) {
    try {
      const limit = parseInt(req.query.limit) || 20;
      const notifications = req.user.role === 'admin'
        ? await NotificationService.getAdminNotifications(req.user.id, limit)
        : await NotificationService.getUserNotifications(req.user.id, limit);

      res.json(notifications);
    } catch (error) {
      console.error('Error getting notifications:', error);
      res.status(500).json({ message: 'Failed to retrieve notifications', error: error.message });
    }
  },

  async getUnreadCount(req, res) {
    try {
      let count;
      if (req.user.role === 'admin') {
        const result = await db('notifications').where({ admin_id: req.user.id, read_at: null }).count('* as count').first();
        count = parseInt(result.count);
      } else {
        // Non-admins only ever get patching reminder notifications.
        count = await NotificationService.getUnreadCount(req.user.id);
      }
      res.json({ count });
    } catch (error) {
      console.error('Error getting unread count:', error);
      res.status(500).json({ message: 'Failed to retrieve unread count', error: error.message });
    }
  },

  async markAsRead(req, res) {
    try {
      const { id } = req.params;
      if (req.user.role === 'admin') {
        await db('notifications').where({ id, admin_id: req.user.id }).update({ read_at: db.fn.now(), is_read: true });
      } else {
        await NotificationService.markAsRead(id, req.user.id);
      }
      res.json({ message: 'Notification marked as read' });
    } catch (error) {
      console.error('Error marking notification as read:', error);
      res.status(500).json({ message: 'Failed to mark notification as read', error: error.message });
    }
  },

  async markAllAsRead(req, res) {
    try {
      if (req.user.role === 'admin') {
        await db('notifications').where({ admin_id: req.user.id, read_at: null }).update({ read_at: db.fn.now(), is_read: true });
      } else {
        await NotificationService.markAllAsRead(req.user.id);
      }
      res.json({ message: 'All notifications marked as read' });
    } catch (error) {
      console.error('Error marking all notifications as read:', error);
      res.status(500).json({ message: 'Failed to mark all notifications as read', error: error.message });
    }
  },

  async checkPatchingReminders(req, res) {
    try {
      await checkImplementationDates();
      const notifications = await NotificationService.getUserNotifications(req.user.id, 10);
      const unreadCount = await NotificationService.getUnreadCount(req.user.id);

      res.json({ message: 'Patching reminders checked successfully', notifications, unreadCount, checked: true });
    } catch (error) {
      console.error('Error checking patching reminders:', error);
      res.status(500).json({ message: 'Failed to check patching reminders', error: error.message });
    }
  },

  async deleteNotification(req, res) {
    try {
      await NotificationService.deleteNotification(req.params.id, req.user.id);
      res.json({ message: 'Notification deleted successfully' });
    } catch (error) {
      console.error('Error deleting notification:', error);
      res.status(500).json({ message: 'Failed to delete notification', error: error.message });
    }
  }
};

module.exports = notificationController;
