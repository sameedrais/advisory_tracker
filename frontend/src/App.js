import React, { useState, useEffect } from 'react';
import { BrowserRouter as Router, Routes, Route, Navigate } from 'react-router-dom';
import { ToastContainer } from 'react-toastify';
import 'bootstrap/dist/css/bootstrap.min.css';
import 'bootstrap/dist/js/bootstrap.bundle.min.js';
import 'react-toastify/dist/ReactToastify.css';

// Import components from the correct paths
import Login from './components/Auth/Login';
import ChangePassword from './components/Auth/ChangePassword';
import ProtectedRoute from './components/Auth/ProtectedRoute';
import AppNavbar from './components/layout/AppNavbar';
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

import TeamSheets from './components/TeamSheets/TeamSheets';
import TeamSheetEditor from './components/TeamSheets/TeamSheetEditor';
import NewsBoard from './components/Advisories/NewsBoard';
import AdvisoryDetails from './components/Advisories/AdvisoryDetails';

import authService from './services/authService';

import './App.css';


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
            <AppNavbar
              user={user}
              theme={theme}
              onToggleTheme={() => setTheme(theme === 'light' ? 'dark' : 'light')}
              onShowChangePassword={() => setShowChangePassword(true)}
              onLogout={handleLogout}
            />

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
                    <ProtectedRoute user={user} roles={['admin']}>
                      <EnhancedAdminDashboard user={user} />
                    </ProtectedRoute>
                  } />

                  {/* Team Dashboard Route */}
                  <Route path="/team-dashboard" element={
                    <ProtectedRoute user={user} roles={['team_member']}>
                      <TeamDashboard user={user} />
                    </ProtectedRoute>
                  } />

                  {/* Admin-only Upload Route */}
                  <Route path="/upload" element={
                    <ProtectedRoute user={user} roles={['admin']}>
                      <SheetUpload />
                    </ProtectedRoute>
                  } />

                  {/* Team member routes */}
                  <Route path="/my-sheets" element={
                    <ProtectedRoute user={user} roles={['team_member']}>
                      <TeamSheets user={user} />
                    </ProtectedRoute>
                  } />

                  {/* Team sheets routes - accessible to any authenticated user;
                      the backend scopes results to the caller's own team. */}
                  <Route path="/team-sheets/:sheetId" element={
                    <ProtectedRoute user={user}><TeamSheets user={user} /></ProtectedRoute>
                  } />
                  <Route path="/team-sheets/:sheetId/edit" element={
                    <ProtectedRoute user={user}><TeamSheetEditor user={user} /></ProtectedRoute>
                  } />

                  {/* Filters accessible to all */}
                  <Route path="/filters" element={
                    <ProtectedRoute user={user}><Filters /></ProtectedRoute>
                  } />

                  {/* Advisories accessible to all */}
                  <Route path="/news-board" element={
                    <ProtectedRoute user={user}><NewsBoard /></ProtectedRoute>
                  } />
                  <Route path="/news-board/:id" element={
                    <ProtectedRoute user={user}><AdvisoryDetails /></ProtectedRoute>
                  } />

                  {/* Admin management routes */}
                  <Route path="/admin/users" element={
                    <ProtectedRoute user={user} roles={['admin']}><AdminUserManagement /></ProtectedRoute>
                  } />
                  <Route path="/admin/team-sheets" element={
                    <ProtectedRoute user={user} roles={['admin']}><TeamSheetSwitcher /></ProtectedRoute>
                  } />
                  <Route path="/admin/team-sheets/:sheetId/:teamKey" element={
                    <ProtectedRoute user={user} roles={['admin']}><AdminTeamSheetView /></ProtectedRoute>
                  } />
                  <Route path="/admin/all-entries" element={
                    <ProtectedRoute user={user} roles={['admin']}><AllEntriesView /></ProtectedRoute>
                  } />
                  <Route path="/admin/custom-advisories" element={
                    <ProtectedRoute user={user} roles={['admin']}><CustomAdvisoryUpload /></ProtectedRoute>
                  } />
                  <Route path="/admin/teams" element={
                    <ProtectedRoute user={user} roles={['admin']}><TeamManagement /></ProtectedRoute>
                  } />

                  {/* Default redirect based on role */}
                  <Route path="/" element={
                    user && user.role === 'admin'
                      ? <Navigate to="/dashboard" />
                      : <Navigate to="/team-dashboard" />
                  } />

                  {/* Every route above now goes through ProtectedRoute, so an
                      unmatched or role-mismatched path always redirects to "/"
                      (which redirects onward by role) instead of leaving the
                      navbar over a blank content area. */}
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
