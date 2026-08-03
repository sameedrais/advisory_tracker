import { useState, useEffect, useCallback } from 'react';
import apiClient from '../services/api';

const POLL_INTERVAL_MS = 30000;
const LAST_CHECK_KEY = 'lastPatchingReminderCheck';

// Single source of truth for fetching/polling/mutating notifications, shared
// by the admin and user nav bell so the two stop drifting out of sync.
export default function useNotifications() {
  const [notifications, setNotifications] = useState([]);
  const [unreadCount, setUnreadCount] = useState(0);
  const [loading, setLoading] = useState(true);
  const [refreshing, setRefreshing] = useState(false);
  const [error, setError] = useState(null);

  const fetchNotifications = useCallback(async () => {
    try {
      setLoading(true);
      const response = await apiClient.get('/notifications');
      setNotifications(response.data);
      setError(null);
    } catch (err) {
      console.error('Error fetching notifications:', err);
      setError('Failed to fetch notifications');
    } finally {
      setLoading(false);
    }
  }, []);

  const fetchUnreadCount = useCallback(async () => {
    try {
      const response = await apiClient.get('/notifications/unread-count');
      setUnreadCount(response.data.count || 0);
    } catch (err) {
      console.error('Error fetching unread count:', err);
      setUnreadCount(0);
    }
  }, []);

  const checkPatchingReminders = useCallback(async (forceCheck = false) => {
    try {
      const today = new Date().toDateString();
      const lastCheckDate = localStorage.getItem(LAST_CHECK_KEY);

      if (!forceCheck && lastCheckDate === today) {
        return;
      }

      const response = await apiClient.post('/notifications/check-patching-reminders', {});

      if (response.data.checked) {
        setNotifications(response.data.notifications);
        setUnreadCount(response.data.unreadCount);

        if (!forceCheck) {
          localStorage.setItem(LAST_CHECK_KEY, today);
        }
      }
    } catch (err) {
      console.error('Error checking patching reminders:', err);
    }
  }, []);

  const refresh = useCallback(async (forceCheck = false) => {
    setRefreshing(true);
    try {
      await checkPatchingReminders(true);
      await fetchNotifications();
      await fetchUnreadCount();
    } catch (err) {
      console.error('Error refreshing notifications:', err);
    } finally {
      setRefreshing(false);
    }
  }, [checkPatchingReminders, fetchNotifications, fetchUnreadCount]);

  const markAsRead = useCallback(async (notificationId) => {
    try {
      await apiClient.put(`/notifications/${notificationId}/read`, {});

      const readAt = new Date().toISOString();
      setNotifications(prev => prev.map(n => (
        n.id === notificationId ? { ...n, read_at: readAt } : n
      )));
      setUnreadCount(prev => Math.max(0, prev - 1));
    } catch (err) {
      console.error('Error marking notification as read:', err);
    }
  }, []);

  const markAllAsRead = useCallback(async () => {
    try {
      await apiClient.put('/notifications/read-all', {});

      const readAt = new Date().toISOString();
      setNotifications(prev => prev.map(n => ({ ...n, read_at: n.read_at || readAt })));
      setUnreadCount(0);
    } catch (err) {
      console.error('Error marking all notifications as read:', err);
    }
  }, []);

  useEffect(() => {
    checkPatchingReminders();
    fetchNotifications();
    fetchUnreadCount();

    const pollInterval = setInterval(() => {
      fetchNotifications();
      fetchUnreadCount();
    }, POLL_INTERVAL_MS);

    return () => clearInterval(pollInterval);
  }, [checkPatchingReminders, fetchNotifications, fetchUnreadCount]);

  return {
    notifications,
    unreadCount,
    loading,
    refreshing,
    error,
    fetchNotifications,
    refresh,
    markAsRead,
    markAllAsRead,
  };
}
