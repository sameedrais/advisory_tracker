const UserService = require('../services/UserService');
const UserManagementService = require('../services/UserManagementService');
const db = require('../config/db');

const userController = {
  // Get all users (Admin only)
  async getAllUsers(req, res) {
    try {
      const users = await UserService.getAllUsers();
      res.json(users);
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  },

  // Get user by ID
  async getUserById(req, res) {
    try {
      const { id } = req.params;
      const user = await UserService.getUserById(id);
      res.json(user);
    } catch (error) {
      const statusCode = error.message === 'User not found' ? 404 : 500;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Create new user (Admin only)
  async createUser(req, res) {
    try {
      const createdBy = req.user ? req.user.id : null;
      const user = await UserService.createUser(req.body, createdBy);
      res.status(201).json(user);
    } catch (error) {
      let statusCode = 500;
      if (error.message === 'User with this email already exists') statusCode = 409;
      else if (error.message === 'Role not found') statusCode = 400;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Update user (Admin or self)
  async updateUser(req, res) {
    try {
      const { id } = req.params;
      const updatedBy = req.user ? req.user.id : null;

      // Check if user is updating themselves or if they're admin
      const requestingUserId = req.user.id;
      const isAdmin = req.user.role === 'admin';
      const userPermissions = await UserService.getUserPermissions(requestingUserId);
      const canManageUsers = isAdmin || userPermissions.some(p => p.name === 'manage_users' || p.name === 'update_users');
      const isSelf = requestingUserId === parseInt(id);

      if (!isSelf && !canManageUsers) {
        return res.status(403).json({ error: 'Insufficient permissions' });
      }

      // role_id/team_id may only be changed by someone with real user-management
      // rights over OTHER accounts - never by a plain self-edit, otherwise a
      // user could grant themselves any role (e.g. admin) via their own profile.
      const user = await UserService.updateUser(id, req.body, updatedBy, {
        allowPrivilegedFields: canManageUsers
      });
      res.json(user);
    } catch (error) {
      let statusCode = 500;
      if (error.message === 'User not found') statusCode = 404;
      else if (error.message === 'Role not found') statusCode = 400;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Delete user (Admin only)
  async deleteUser(req, res) {
    try {
      const { id } = req.params;
      await UserService.deleteUser(id);
      res.status(204).send();
    } catch (error) {
      const statusCode = error.message === 'User not found' ? 404 : 500;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Login
  async login(req, res) {
    try {
      const { username, email, password } = req.body;
      const usernameOrEmail = username || email;
      
      if (!usernameOrEmail || !password) {
        return res.status(400).json({ error: 'Username/email and password are required' });
      }
      
      const result = await UserService.authenticateUser(usernameOrEmail, password);
      res.json(result);
    } catch (error) {
      let statusCode = 500;
      if (error.message === 'Invalid credentials') statusCode = 401;
      else if (error.message === 'Account is not active') statusCode = 403;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Get current user profile
  async getProfile(req, res) {
    try {
      const user = await UserService.getUserById(req.user.id);
      const permissions = await UserService.getUserPermissions(req.user.id);
      res.json({
        ...user,
        role: user.role_name, // Add explicit role field for frontend compatibility
        permissions: permissions.map(p => p.name)
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  },

  // Update current user profile
  async updateProfile(req, res) {
    try {
      // Explicit allowlist rather than a denylist - a denylist here previously
      // missed team_id/is_active, which would have let a user silently move
      // themselves to another team or flip their own active flag.
      const { username, email, first_name, last_name, department, password } = req.body;
      const allowedFields = { username, email, first_name, last_name, department, password };

      // allowPrivilegedFields is intentionally omitted (defaults to false) -
      // this is always a self-edit, so role_id/team_id can never be set here.
      const user = await UserService.updateUser(req.user.id, allowedFields, req.user.id);
      res.json(user);
    } catch (error) {
      const statusCode = error.message === 'User not found' ? 404 : 500;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Change user status (Admin only)
  async changeUserStatus(req, res) {
    try {
      const { id } = req.params;
      const { status } = req.body;
      const updatedBy = req.user ? req.user.id : null;
      
      const user = await UserService.changeUserStatus(id, status, updatedBy);
      res.json(user);
    } catch (error) {
      let statusCode = 500;
      if (error.message === 'User not found') statusCode = 404;
      else if (error.message === 'Invalid status') statusCode = 400;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Get user permissions
  async getUserPermissions(req, res) {
    try {
      const { id } = req.params;
      const permissions = await UserService.getUserPermissions(id);
      res.json(permissions);
    } catch (error) {
      const statusCode = error.message === 'User not found' ? 404 : 500;
      res.status(statusCode).json({ error: error.message });
    }
  },

  // Grant a per-user permission override (Admin only)
  async updateUserPermissions(req, res) {
    try {
      const { id } = req.params;
      const { permissions } = req.body;

      if (!Array.isArray(permissions)) {
        return res.status(400).json({ error: 'Permissions must be an array' });
      }

      await UserManagementService.updateUserPermissions(id, permissions);
      res.json({ message: 'User permissions updated successfully' });
    } catch (error) {
      console.error('Error updating user permissions:', error);
      res.status(500).json({ error: 'Failed to update user permissions' });
    }
  },

  // Reassign a user to a different team by team name (Admin only). `users`
  // has no `team` string column - team membership lives entirely in
  // `users.team_id` (FK to teams.id), which is what every other consumer
  // (team_products, team_sheets, admin/teams/stats user counts) reads.
  async updateUserTeam(req, res) {
    try {
      const { id } = req.params;
      const { team } = req.body;

      let teamId = null;
      if (team) {
        const teamRecord = await db('teams')
          .whereRaw('LOWER(name) = LOWER(?)', [String(team).trim()])
          .where('is_active', true)
          .first();

        if (!teamRecord) {
          return res.status(400).json({ error: `Invalid team: "${team}" is not an active team` });
        }
        teamId = teamRecord.id;
      }

      const updatedUser = await UserManagementService.updateUser(id, { team_id: teamId });

      res.json({
        message: 'User team assignment updated successfully',
        user: { ...updatedUser, password: undefined }
      });
    } catch (error) {
      console.error('Error updating user team:', error);
      res.status(500).json({ error: 'Failed to update user team assignment' });
    }
  }
};

module.exports = userController;
