const express = require('express');
const router = express.Router();
const { auth } = require('../middlewares/auth');
const notificationController = require('../controllers/notificationController');

router.get('/', auth, notificationController.getNotifications);
router.get('/unread-count', auth, notificationController.getUnreadCount);
router.put('/:id/read', auth, notificationController.markAsRead);
router.put('/read-all', auth, notificationController.markAllAsRead);
router.post('/check-patching-reminders', auth, notificationController.checkPatchingReminders);
router.delete('/:id', auth, notificationController.deleteNotification);

module.exports = router;
