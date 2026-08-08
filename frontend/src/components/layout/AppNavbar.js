import React from 'react';
import { NavLink } from 'react-router-dom';
import NotificationPanel from '../common/NotificationPanel';

// Top navigation bar - split out of App.js, which was carrying ~130 lines
// of nav markup inline alongside its routing and auth-check logic.
const AppNavbar = ({ user, theme, onToggleTheme, onShowChangePassword, onLogout }) => {
  // The collapsed mobile nav doesn't auto-close on link click by default -
  // without this, tapping a nav item on a small screen navigates but leaves
  // the expanded menu covering the page.
  const closeMobileNav = () => {
    const el = document.getElementById('mainNavbarCollapse');
    if (el && el.classList.contains('show') && window.bootstrap) {
      window.bootstrap.Collapse.getOrCreateInstance(el).hide();
    }
  };

  return (
    <nav className="navbar navbar-expand-lg app-navbar">
      <div className="container-fluid">
        <span className="navbar-brand mb-0 h1 app-navbar-brand">
          <i className="fas fa-shield-alt me-2"></i>
          <span>Advisory Tracker</span>
        </span>

        <button
          className="navbar-toggler"
          type="button"
          data-bs-toggle="collapse"
          data-bs-target="#mainNavbarCollapse"
          aria-controls="mainNavbarCollapse"
          aria-expanded="false"
          aria-label="Toggle navigation"
        >
          <span className="navbar-toggler-icon"></span>
        </button>

        <div className="collapse navbar-collapse" id="mainNavbarCollapse">
          {/* Navigation Links */}
          <div className="navbar-nav me-auto">
            {user.role === 'admin' && (
              <NavLink className="nav-link" onClick={closeMobileNav} to="/dashboard">
                <i className="fas fa-tachometer-alt"></i>
                <span>Admin Dashboard</span>
              </NavLink>
            )}
            {user.role !== 'admin' && (
              <NavLink className="nav-link" onClick={closeMobileNav} to="/team-dashboard">
                <i className="fas fa-users"></i>
                <span>Team Dashboard</span>
              </NavLink>
            )}
            {user.role === 'admin' && (
              <NavLink className="nav-link" onClick={closeMobileNav} to="/upload">
                <i className="fas fa-upload"></i>
                <span>Upload</span>
              </NavLink>
            )}
            {user.role !== 'admin' && (
              <NavLink className="nav-link" onClick={closeMobileNav} to="/my-sheets">
                <i className="fas fa-clipboard-list"></i>
                <span>My Sheets</span>
              </NavLink>
            )}
            <NavLink className="nav-link" onClick={closeMobileNav} to="/news-board">
              <i className="fas fa-newspaper"></i>
              <span>News Board</span>
            </NavLink>
            {user.role === 'admin' && (
              <NavLink className="nav-link" onClick={closeMobileNav} to="/admin/users">
                <i className="fas fa-users-cog"></i>
                <span>Users</span>
              </NavLink>
            )}
            {user.role === 'admin' && (
              <NavLink className="nav-link" onClick={closeMobileNav} to="/admin/team-sheets">
                <i className="fas fa-chart-bar"></i>
                <span>Submissions Overview</span>
              </NavLink>
            )}
            {user.role === 'admin' && (
              <NavLink className="nav-link" onClick={closeMobileNav} to="/admin/all-entries">
                <i className="fas fa-list-alt"></i>
                <span>All Entries</span>
              </NavLink>
            )}
            {user.role === 'admin' && (
              <NavLink className="nav-link" onClick={closeMobileNav} to="/admin/custom-advisories">
                <i className="fas fa-bullhorn"></i>
                <span>Custom Advisories</span>
              </NavLink>
            )}
            {user.role === 'admin' && (
              <NavLink className="nav-link" onClick={closeMobileNav} to="/admin/teams">
                <i className="fas fa-sitemap"></i>
                <span>Teams</span>
              </NavLink>
            )}
          </div>

          <div className="navbar-nav ms-auto align-items-lg-center">
            <div className="nav-item me-lg-2 my-2 my-lg-0 d-flex align-items-center">
              <button
                type="button"
                className="theme-toggle-btn-icon"
                onClick={onToggleTheme}
                aria-pressed={theme === 'dark'}
                aria-label={theme === 'light' ? 'Switch to dark mode' : 'Switch to light mode'}
                title={theme === 'light' ? 'Switch to dark mode' : 'Switch to light mode'}
              >
                <i className={`fas ${theme === 'light' ? 'fa-moon' : 'fa-sun'}`}></i>
              </button>
            </div>
            {/* Notification bell - available to every logged-in user */}
            <div className="nav-item me-lg-2 my-2 my-lg-0 d-flex align-items-center">
              <NotificationPanel />
            </div>

            <div className="nav-item dropdown">
              <button className="nav-link dropdown-toggle btn btn-link user-menu-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                <i className="fas fa-user me-1"></i>
                {user.first_name ? `${user.first_name} ${user.last_name}` : user.username || user.email}
                {user.role && (
                  <span className="badge user-role-badge ms-2">{user.role}</span>
                )}
              </button>
              <ul className="dropdown-menu dropdown-menu-end">
                <li>
                  <button
                    className="dropdown-item"
                    onClick={onShowChangePassword}
                  >
                    <i className="fas fa-key me-2"></i>
                    Change Password
                  </button>
                </li>
                <li><hr className="dropdown-divider" /></li>
                <li>
                  <button className="dropdown-item" onClick={onLogout}>
                    <i className="fas fa-sign-out-alt me-2"></i>
                    Logout
                  </button>
                </li>
              </ul>
            </div>
          </div>
        </div>
      </div>
    </nav>
  );
};

export default AppNavbar;
