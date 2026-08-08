const UserManagementService = require('../services/UserManagementService');

const userManagementController = {
  async getAllUsers(req, res) {
    try {
      const users = await UserManagementService.getAllUsers();
      res.json(users);
    } catch (error) {
      console.error('Error fetching users:', error);
      res.status(500).json({ error: 'Failed to fetch users' });
    }
  },

  async createUser(req, res) {
    try {
      const newUser = await UserManagementService.createUser({ ...req.body }, req.user.id);
      res.status(201).json(newUser);
    } catch (error) {
      console.error('Error creating user:', error);
      if (error.message.includes('already exists')) {
        res.status(409).json({ error: error.message });
      } else {
        res.status(500).json({ error: 'Failed to create user' });
      }
    }
  },

  async updateUser(req, res) {
    try {
      const updatedUser = await UserManagementService.updateUser(parseInt(req.params.id), req.body, req.user.id);
      res.json(updatedUser);
    } catch (error) {
      console.error('Error updating user:', error);
      res.status(500).json({ error: 'Failed to update user' });
    }
  },

  async deleteUser(req, res) {
    try {
      const userId = parseInt(req.params.id);
      if (userId === req.user.id) {
        return res.status(400).json({ error: 'Cannot delete your own account' });
      }
      const result = await UserManagementService.deleteUser(userId);
      res.json(result);
    } catch (error) {
      console.error('Error deleting user:', error);
      res.status(500).json({ error: 'Failed to delete user' });
    }
  },

  async updateUserStatus(req, res) {
    try {
      const userId = parseInt(req.params.id);
      const { isActive } = req.body;
      if (userId === req.user.id && !isActive) {
        return res.status(400).json({ error: 'Cannot deactivate your own account' });
      }
      const user = await UserManagementService.toggleUserStatus(userId, isActive);
      res.json(user);
    } catch (error) {
      console.error('Error updating user status:', error);
      res.status(500).json({ error: 'Failed to update user status' });
    }
  },

  async getUserPermissions(req, res) {
    try {
      const permissions = await UserManagementService.getUserPermissions(parseInt(req.params.id));
      res.json(permissions);
    } catch (error) {
      console.error('Error fetching user permissions:', error);
      res.status(500).json({ error: 'Failed to fetch user permissions' });
    }
  },

  async getRoles(req, res) {
    try {
      const roles = await UserManagementService.getRoles();
      res.json(roles);
    } catch (error) {
      console.error('Error fetching roles:', error);
      res.status(500).json({ error: 'Failed to fetch roles' });
    }
  },

  async getPermissions(req, res) {
    try {
      const permissions = await UserManagementService.getAvailablePermissions();
      res.json(permissions);
    } catch (error) {
      console.error('Error fetching permissions:', error);
      res.status(500).json({ error: 'Failed to fetch permissions' });
    }
  },

  async getTeams(req, res) {
    try {
      const teams = await UserManagementService.getTeams();
      res.json(teams);
    } catch (error) {
      console.error('Error fetching teams:', error);
      res.status(500).json({ error: 'Failed to fetch teams' });
    }
  }
};

module.exports = userManagementController;
