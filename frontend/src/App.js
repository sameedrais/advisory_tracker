import React, { useState, useEffect } from 'react';
import { BrowserRouter as Router, Routes, Route, Navigate, NavLink, useParams } from 'react-router-dom';
import { ToastContainer } from 'react-toastify';
import 'bootstrap/dist/css/bootstrap.min.css';
import 'bootstrap/dist/js/bootstrap.bundle.min.js';
import 'react-toastify/dist/ReactToastify.css';

// Import components from the correct paths
import Login from './components/Auth/Login';
import ChangePassword from './components/Auth/ChangePassword';
import { AdminProtectedRoute, TeamProtectedRoute } from './components/Auth/ProtectedRoute';
import EnhancedAdminDashboard from './components/Admin/EnhancedAdminDashboard';
import TeamDashboard from './components/Dashboard/TeamDashboard';
import SheetUpload from './components/SheetUpload/SheetUpload';
import Filters from './components/Filters/Filters';
import AdminUserManagement from './components/Admin/AdminUserManagement';
import TeamSheetSwitcher from './components/Admin/TeamSheetSwitcher';
import AdminTeamSheetView from './components/Admin/AdminTeamSheetView';
import AllEntriesView from './components/Admin/AllEntriesView';
import CustomAdvisoryUpload from './components/Admin/CustomAdvisoryUpload';
import TeamManagement from './components/Admin/TeamManagement';

import NotificationPanel from './components/common/NotificationPanel';
import TeamSheets from './components/TeamSheets/TeamSheets';
import TeamSheetEditor from './components/TeamSheets/TeamSheetEditor';
import NewsBoard from './components/Advisories/NewsBoard';
import AdvisoryDetails from './components/Advisories/AdvisoryDetails';

import authService from './services/authService';

import './App.css';

// Redirect component for non-admin users trying to access regular edit


function App() {
  const [user, setUser] = useState(null);
  const [loading, setLoading] = useState(true);
  const [showChangePassword, setShowChangePassword] = useState(false);
  const [theme, setTheme] = useState(() => localStorage.getItem('theme') || 'light');

  useEffect(() => {
    checkAuthStatus();
  }, []);

  useEffect(() => {
    document.body.setAttribute('data-theme', theme);
    // Bootstrap 5.3 ships its own complete dark palette (forms, tables,
    // alerts, badges, ...) behind [data-bs-theme=dark], but this app only
    // ever set its own `data-theme` attribute - so every Bootstrap-native
    // element we hadn't hand-themed (inputs, selects, table cells, etc.)
    // stayed stuck on Bootstrap's light defaults regardless of theme,
    // which is why dark mode looked broken on form-heavy/table-heavy
    // pages. Mirroring the same value onto data-bs-theme turns Bootstrap's
    // own dark styling on for free wherever we haven't overridden it; our
    // existing !important rules still win where we have.
    document.body.setAttribute('data-bs-theme', theme);
    localStorage.setItem('theme', theme);
  }, [theme]);

  const checkAuthStatus = async () => {
    try {
      const isAuthenticated = await authService.verifyToken();
      if (isAuthenticated) {
        const userData = authService.getCurrentUser();
        setUser(userData);
      }
    } catch (error) {
      console.error('Auth check failed:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleLogin = (userData) => {
    setUser(userData);
  };

  const handleLogout = () => {
    authService.logout();
    setUser(null);
  };

  // The collapsed mobile nav doesn't auto-close on link click by default -
  // without this, tapping a nav item on a small screen navigates but leaves
  // the expanded menu covering the page.
  const closeMobileNav = () => {
    const el = document.getElementById('mainNavbarCollapse');
    if (el && el.classList.contains('show') && window.bootstrap) {
      window.bootstrap.Collapse.getOrCreateInstance(el).hide();
    }
  };

  if (loading) {
    return (
      <div className="d-flex justify-content-center align-items-center vh-100">
        <div className="spinner-border text-primary" role="status">
          <span className="visually-hidden">Loading...</span>
        </div>
      </div>
    );
  }

  return (
    <Router>
      <div className="App">
        {user ? (
          <>
            {/* Navigation */}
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
                        onClick={() => setTheme(theme === 'light' ? 'dark' : 'light')}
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
                            onClick={() => setShowChangePassword(true)}
                          >
                            <i className="fas fa-key me-2"></i>
                            Change Password
                          </button>
                        </li>
                        <li><hr className="dropdown-divider" /></li>
                        <li>
                          <button className="dropdown-item" onClick={handleLogout}>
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

            {/* Main Content */}
            <div className="container-fluid mt-3">
              {showChangePassword ? (
                <div className="row justify-content-center">
                  <div className="col-md-6">
                    <ChangePassword onCancel={() => setShowChangePassword(false)} />
                  </div>
                </div>
              ) : (
                <Routes>
                  {/* Admin-only Dashboard Route */}
                  <Route path="/dashboard" element={
                    <AdminProtectedRoute user={user}>
                      <EnhancedAdminDashboard user={user} />
                    </AdminProtectedRoute>
                  } />
                  
                  {/* Team Dashboard Route */}
                  <Route path="/team-dashboard" element={
                    <TeamProtectedRoute user={user}>
                      <TeamDashboard user={user} />
                    </TeamProtectedRoute>
                  } />
                  
                  {/* Admin-only Upload Route */}
                  {user && user.role === 'admin' && (
                    <Route path="/upload" element={<SheetUpload />} />
                  )}
                  
                  {/* Team member routes */}
                  {user && user.role !== 'admin' && (
                    <Route path="/my-sheets" element={<TeamSheets user={user} />} />
                  )}
                  {/* Team sheets routes - accessible to all users */}
                  <Route path="/team-sheets/:sheetId" element={<TeamSheets user={user} />} />
                  <Route path="/team-sheets/:sheetId/edit" element={<TeamSheetEditor user={user} />} />
                  
                  {/* Filters accessible to all */}
                  <Route path="/filters" element={<Filters />} />
                  
                  {/* Advisories accessible to all */}
                  <Route path="/news-board" element={<NewsBoard />} />
                  <Route path="/news-board/:id" element={<AdvisoryDetails />} />
                  
                  {/* Admin management routes */}
                  {user && user.role === 'admin' && (
                    <Route path="/admin/users" element={<AdminUserManagement />} />
                  )}
                  {user && user.role === 'admin' && (
                    <Route path="/admin/team-sheets" element={<TeamSheetSwitcher />} />
                  )}
                  {user && user.role === 'admin' && (
                    <Route path="/admin/team-sheets/:sheetId/:teamKey" element={<AdminTeamSheetView />} />
                  )}
                  {user && user.role === 'admin' && (
                    <Route path="/admin/all-entries" element={<AllEntriesView />} />
                  )}
                  {user && user.role === 'admin' && (
                    <Route path="/admin/custom-advisories" element={<CustomAdvisoryUpload />} />
                  )}
                  {user && user.role === 'admin' && (
                    <Route path="/admin/teams" element={<TeamManagement />} />
                  )}


                  {/* Default redirect based on role */}
                  <Route path="/" element={
                    user && user.role === 'admin'
                      ? <Navigate to="/dashboard" />
                      : <Navigate to="/team-dashboard" />
                  } />

                  {/* Admin routes above are rendered conditionally, so for a
                      non-admin they simply do not exist and React Router
                      matched nothing - a team member opening /admin/users got
                      the navbar over a blank content area with no 404 and no
                      redirect. Send any unmatched path back to the role-based
                      landing page instead. */}
                  <Route path="*" element={<Navigate to="/" replace />} />
                </Routes>
              )}
            </div>
          </>
        ) : (
          <Login onLogin={handleLogin} theme={theme} setTheme={setTheme} />
        )}
        
        {/* Toast Container for notifications */}
        <ToastContainer
          position="top-right"
          autoClose={5000}
          hideProgressBar={false}
          newestOnTop={false}
          closeOnClick
          rtl={false}
          pauseOnFocusLoss
          draggable
          pauseOnHover
        />
      </div>
    </Router>
  );
}

export default App;
