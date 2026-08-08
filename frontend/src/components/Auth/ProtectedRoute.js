import React from 'react';
import { Navigate } from 'react-router-dom';

// Single route-protection idiom for the whole app. Previously two different
// patterns coexisted: an <AdminProtectedRoute>/<TeamProtectedRoute> wrapper
// for the two dashboards, and a `{user.role === 'admin' && <Route/>}`
// conditional for six other admin pages - which meant those six routes
// simply didn't exist for a non-admin (React Router matched nothing, and a
// bookmarked/typed URL rendered a blank content area) rather than
// redirecting anywhere. Every protected route now goes through here and
// falls back to the role-based landing page ("/", which App.js redirects
// onward) on a role mismatch.
const ProtectedRoute = ({ user, roles, children }) => {
  if (!user) {
    return <Navigate to="/" replace />;
  }
  if (roles && !roles.includes(user.role)) {
    return <Navigate to="/" replace />;
  }
  return children;
};

export default ProtectedRoute;
