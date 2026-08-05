const jwt = require('jsonwebtoken');
const db = require('../config/db');

const requireAuth = async (req, res, next) => {
  try {
    // console.log("in this request")
    const token = req.header('Authorization')?.replace('Bearer ', '');
    // console.log("token is",token)
    if (!token) {
      return res.status(401).json({ error: 'Access denied. No token provided.' });
    }

    // console.log("trying to parse jwt token")
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    // console.log("decoded is",decoded)
    const user = await db('users')
      .select('users.id', 'users.username', 'users.email', 'roles.name as role', 'users.is_active', 'users.team_id')
      .leftJoin('roles', 'users.role_id', 'roles.id')
      .where('users.id', decoded.userId)
      .first();
    
    if (!user || !user.is_active) {
      return res.status(401).json({ error: 'Invalid token or inactive user.' });
    }

    // This used to read ONLY the user_permissions table, which is empty in
    // every environment - so req.user.permissions was always [] and every
    // route guarded by requirePermission() below was admin-only in practice,
    // no matter what the seeds granted. Meanwhile middlewares/rbac.js (used by
    // routes/sheets.js) reads role_permissions, which IS populated. The same
    // permission name therefore passed in one file and failed in the other,
    // so non-admin roles were denied permissions the seed granted them on
    // every route guarded through this file while succeeding on sheet routes.
    //
    // Both stores are now consulted: role_permissions provides the baseline
    // for the user's role, user_permissions layers per-user overrides on top.
    const [userPermissions, rolePermissions] = await Promise.all([
      db('user_permissions').select('permission').where('user_id', user.id),
      db('role_permissions')
        .join('permissions', 'role_permissions.permission_id', 'permissions.id')
        .join('users', 'users.role_id', 'role_permissions.role_id')
        .where('users.id', user.id)
        .select('permissions.name as permission')
    ]);

    user.permissions = [
      ...new Set([
        ...rolePermissions.map(p => p.permission),
        ...userPermissions.map(p => p.permission)
      ])
    ];

    req.user = user;
    next();
  } catch (error) {
    console.log("error is",error)
    res.status(401).json({ error: 'Invalid token.' });
  }
};

const requireRole = (allowedRoles) => {
  return (req, res, next) => {
    if (!req.user) {
      return res.status(401).json({ error: 'Authentication required.' });
    }
    
    if (!allowedRoles.includes(req.user.role)) {
      return res.status(403).json({ error: 'Insufficient permissions. Required role: ' + allowedRoles.join(' or ') });
    }
    
    next();
  };
};

const requirePermission = (requiredPermission) => {
  return (req, res, next) => {
    if (!req.user) {
      return res.status(401).json({ error: 'Authentication required.' });
    }
    
    // Admin role has all permissions
    if (req.user.role === 'admin') {
      return next();
    }
    
    if (!req.user.permissions.includes(requiredPermission)) {
      return res.status(403).json({ error: `Insufficient permissions. Required: ${requiredPermission}` });
    }
    
    next();
  };
};

const requireAnyPermission = (requiredPermissions) => {
  return (req, res, next) => {
    if (!req.user) {
      return res.status(401).json({ error: 'Authentication required.' });
    }
    
    // Admin role has all permissions
    if (req.user.role === 'admin') {
      return next();
    }
    
    const hasPermission = requiredPermissions.some(perm => req.user.permissions.includes(perm));
    if (!hasPermission) {
      return res.status(403).json({ error: `Insufficient permissions. Required one of: ${requiredPermissions.join(', ')}` });
    }
    
    next();
  };
};

// Legacy export for backwards compatibility
const auth = requireAuth;

module.exports = {
  auth,
  requireAuth,
  requireRole,
  requirePermission,
  requireAnyPermission,
  requireOwnershipOrAdmin: () => {
    return async (req, res, next) => {
      if (!req.user) {
        return res.status(401).json({ error: 'Authentication required' });
      }
      
      const userId = parseInt(req.params.id);
      
      // Allow if user is accessing their own data or is an admin
      if (req.user.id === userId || req.user.role === 'admin') {
        return next();
      }
      
      return res.status(403).json({ error: 'Access denied. Can only access own data.' });
    };
  }
};
