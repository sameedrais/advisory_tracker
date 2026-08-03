import React, { useState } from 'react';
import useNotifications from '../../hooks/useNotifications';
import authService from '../../services/authService';
import './NotificationPanel.css';

const formatTimeAgo = (dateString) => {
  const date = new Date(dateString);
  const now = new Date();
  const diffInMinutes = Math.floor((now - date) / (1000 * 60));

  if (diffInMinutes < 1) return 'Just now';
  if (diffInMinutes < 60) return `${diffInMinutes}m ago`;

  const diffInHours = Math.floor(diffInMinutes / 60);
  if (diffInHours < 24) return `${diffInHours}h ago`;

  const diffInDays = Math.floor(diffInHours / 24);
  if (diffInDays < 7) return `${diffInDays}d ago`;

  return date.toLocaleDateString();
};

// Single bell + dropdown shared by both the admin and user nav bars.
// Replaces the old Admin/NotificationPanel.js and Dashboard/UserNotificationPanel.js,
// which duplicated ~450 lines of near-identical markup and fetch logic.
const NotificationPanel = () => {
  const {
    notifications,
    unreadCount,
    loading,
    refreshing,
    error,
    refresh,
    markAsRead,
    markAllAsRead,
  } = useNotifications();
  const [showPanel, setShowPanel] = useState(false);

  const isAdmin = authService.getCurrentUser()?.role === 'admin';

  const viewEntryUrl = (notification) => {
    const base = isAdmin
      ? `/admin/team-sheets/${notification.data.sheet_id}`
      : `/team-sheets/${notification.data.sheet_id}`;

    return notification.type === 'patching_reminder'
      ? `${base}?highlight_entry=${notification.data.entry_id}`
      : base;
  };

  return (
    <div className="notification-panel">
      <div className="position-relative">
        <button
          className="btn btn-outline-secondary position-relative"
          onClick={() => setShowPanel(!showPanel)}
          title="Notifications"
        >
          <i className="fas fa-bell"></i>
          {unreadCount > 0 && (
            <span className="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger notification-badge">
              {unreadCount > 99 ? '99+' : unreadCount}
            </span>
          )}
        </button>

        {showPanel && (
          <div className="notification-dropdown">
            <div className="d-flex justify-content-between align-items-center p-3 border-bottom">
              <h6 className="mb-0 fw-bold">
                <i className="fas fa-bell me-2"></i>
                Notifications
                {unreadCount > 0 && (
                  <span className="badge bg-danger ms-2">{unreadCount}</span>
                )}
              </h6>
              <div>
                <button
                  className="btn btn-sm btn-link text-info p-0 me-2"
                  onClick={() => refresh(false)}
                  title="Refresh notifications and check patching reminders"
                  disabled={refreshing}
                >
                  <i className={`fas fa-sync-alt ${refreshing ? 'fa-spin' : ''}`}></i>
                </button>
                <button
                  className="btn btn-sm btn-link text-warning p-0 me-2"
                  onClick={() => refresh(true)}
                  title="Force check patching reminders (bypass daily limit)"
                  disabled={refreshing}
                >
                  <i className="fas fa-exclamation-triangle"></i>
                </button>
                {unreadCount > 0 && (
                  <button
                    className="btn btn-sm btn-link text-primary p-0 me-2"
                    onClick={markAllAsRead}
                  >
                    Mark all read
                  </button>
                )}
                <button
                  className="btn btn-sm btn-link text-secondary p-0"
                  onClick={() => setShowPanel(false)}
                >
                  <i className="fas fa-times"></i>
                </button>
              </div>
            </div>

            {notifications.length > 0 && (
              <div className="p-2 bg-light border-bottom">
                <div className="row text-center">
                  <div className="col-4">
                    <small className="text-muted d-block">Total</small>
                    <strong>{notifications.length}</strong>
                  </div>
                  <div className="col-4">
                    <small className="text-muted d-block">Unread</small>
                    <strong className="text-danger">{unreadCount}</strong>
                  </div>
                  <div className="col-4">
                    <small className="text-muted d-block">Today</small>
                    <strong className="text-info">
                      {notifications.filter(n => {
                        const today = new Date().toDateString();
                        return today === new Date(n.created_at).toDateString();
                      }).length}
                    </strong>
                  </div>
                </div>
              </div>
            )}

            <div className="notification-list">
              {loading ? (
                <div className="text-center p-3">
                  <div className="spinner-border spinner-border-sm" role="status">
                    <span className="visually-hidden">Loading...</span>
                  </div>
                </div>
              ) : error ? (
                <div className="text-center p-3 text-danger">
                  <i className="fas fa-exclamation-triangle"></i>
                  <br />
                  {error}
                </div>
              ) : notifications.length === 0 ? (
                <div className="text-center p-4 text-muted">
                  <i className="fas fa-inbox fa-2x mb-2"></i>
                  <br />
                  No notifications yet
                </div>
              ) : unreadCount === 0 ? (
                <>
                  <div className="text-center p-3 text-muted border-bottom">
                    <i className="fas fa-check-circle text-success me-1"></i>
                    All caught up
                  </div>
                  {notifications.map(notification => (
                    <NotificationItem
                      key={notification.id}
                      notification={notification}
                      viewEntryUrl={viewEntryUrl}
                      onMarkAsRead={markAsRead}
                    />
                  ))}
                </>
              ) : (
                notifications.map(notification => (
                  <NotificationItem
                    key={notification.id}
                    notification={notification}
                    viewEntryUrl={viewEntryUrl}
                    onMarkAsRead={markAsRead}
                  />
                ))
              )}
            </div>

            {notifications.length > 0 && (
              <div className="text-center p-2 border-top">
                <button
                  className="btn btn-sm btn-outline-primary"
                  onClick={() => refresh(false)}
                  disabled={refreshing}
                >
                  <i className="fas fa-sync-alt me-1"></i>
                  Refresh
                </button>
              </div>
            )}
          </div>
        )}
      </div>

      {showPanel && (
        <div
          className="notification-overlay"
          onClick={() => setShowPanel(false)}
        ></div>
      )}
    </div>
  );
};

const NotificationItem = ({ notification, viewEntryUrl, onMarkAsRead }) => {
  const isUnread = !notification.read_at;
  const isPatchingReminder = notification.type === 'patching_reminder';

  return (
    <div
      className={`notification-item p-3 border-bottom ${isUnread ? 'unread' : 'read'} ${
        isPatchingReminder ? 'bg-warning bg-opacity-10 border-warning' : isUnread ? 'bg-light' : ''
      }`}
    >
      <div className="d-flex">
        <div className="flex-shrink-0 me-2">
          {isPatchingReminder ? (
            <div className="text-warning">
              <i className="fas fa-exclamation-triangle notification-item-icon-sm"></i>
            </div>
          ) : (
            <div className={`rounded-circle d-flex align-items-center justify-content-center notification-unread-dot ${isUnread ? 'bg-primary' : 'bg-secondary'}`}>
            </div>
          )}
        </div>
        <div className="flex-grow-1">
          <div className="d-flex justify-content-between align-items-start">
            <h6 className={`mb-1 fw-bold notification-item-title ${isPatchingReminder ? 'text-warning' : ''}`}>
              {notification.title}
            </h6>
            <small className="text-muted">
              {formatTimeAgo(notification.created_at)}
            </small>
          </div>
          <p className="mb-2 text-muted notification-item-message">
            {notification.message}
          </p>

          {notification.data && (
            <div className="entry-details mb-2">
              <div className="d-flex flex-column gap-1">
                {isPatchingReminder ? (
                  <>
                    {notification.data.product_name && (
                      <div className="d-flex">
                        <strong className="text-dark me-2">Product:</strong>
                        <span className="text-warning fw-bold">{notification.data.product_name}</span>
                      </div>
                    )}
                    {notification.data.vendor && (
                      <div className="d-flex">
                        <strong className="text-dark me-2">Vendor:</strong>
                        <span className="text-info">{notification.data.vendor}</span>
                      </div>
                    )}
                    {notification.data.patching_date && (
                      <div className="d-flex">
                        <strong className="text-dark me-2">Due Date:</strong>
                        <span className="text-danger fw-bold">
                          {new Date(notification.data.patching_date).toLocaleDateString()}
                        </span>
                      </div>
                    )}
                    {notification.data.current_status && (
                      <div className="d-flex">
                        <strong className="text-dark me-2">Status:</strong>
                        <span className="text-secondary">{notification.data.current_status}</span>
                      </div>
                    )}
                  </>
                ) : (
                  <>
                    {notification.data.sheet_title && (
                      <div className="d-flex">
                        <strong className="text-dark me-2">Sheet:</strong>
                        <span className="text-primary">{notification.data.sheet_title}</span>
                      </div>
                    )}
                    {notification.data.team_name && (
                      <div className="d-flex">
                        <strong className="text-dark me-2">Team:</strong>
                        <span className="text-muted">{notification.data.team_name}</span>
                      </div>
                    )}
                    {notification.data.action && (
                      <div className="d-flex">
                        <strong className="text-dark me-2">Action:</strong>
                        <span className="text-info">{notification.data.action}</span>
                      </div>
                    )}
                  </>
                )}
              </div>
            </div>
          )}

          <div className="d-flex justify-content-between align-items-center mt-2">
            <div>
              {notification.data && notification.data.sheet_id && (
                <button
                  className={`btn btn-sm me-2 notification-action-btn-sm ${
                    isPatchingReminder ? 'btn-warning' : 'btn-outline-primary'
                  }`}
                  onClick={(e) => {
                    e.stopPropagation();
                    window.open(viewEntryUrl(notification), '_blank');
                  }}
                >
                  <i className={`fas ${isPatchingReminder ? 'fa-exclamation-triangle' : 'fa-eye'} me-1`}></i>
                  {isPatchingReminder ? 'View Entry' : 'View Sheet'}
                </button>
              )}
            </div>
            <div>
              {isUnread && (
                <button
                  className="btn btn-sm btn-link text-primary p-0 notification-mark-read-btn"
                  onClick={(e) => {
                    e.stopPropagation();
                    onMarkAsRead(notification.id);
                  }}
                >
                  Mark as read
                </button>
              )}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

export default NotificationPanel;
