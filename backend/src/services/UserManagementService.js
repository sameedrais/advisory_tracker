const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
const db = require('../config/db');

class UserManagementService {
  static async createUser(userData, createdBy) {
    try {
      const { username, email, password, first_name, last_name, role, team, role_id, team_id, permissions = [] } = userData;
      
      // Check if user already exists
      const existingUser = await db('users').where('email', email).orWhere('username', username).first();
      if (existingUser) {
        throw new Error('User with this email or username already exists');
      }

      let finalRoleId = role_id;
      let finalTeamId = team_id;

      // If role name is provided instead of role_id, look it up
      if (role && !role_id) {
        const roleRecord = await db('roles').where('name', role).first();
        if (!roleRecord) {
          throw new Error(`Role '${role}' not found`);
        }
        finalRoleId = roleRecord.id;
      }

      // If team name is provided instead of team_id, look it up
      if (team && !team_id) {
        let teamRecord = await db('teams').where('name', team).first();
        
        if (!teamRecord) {
          // Try case-insensitive lookup
          teamRecord = await db('teams').whereRaw('LOWER(name) = ?', [team.toLowerCase()]).first();
        }

        if (!teamRecord) {
          // Default to the first active team if specified team not found
          console.warn(`Team '${team}' not found, seeking default...`);
          const defaultTeam = await db('teams').where('is_active', true).first();
          if (defaultTeam) {
            finalTeamId = defaultTeam.id;
          }
        } else {
          finalTeamId = teamRecord.id;
        }
      }
      
      // Hash password
      const hashedPassword = await bcrypt.hash(password, 10);
      
      // Insert user with only valid database columns
      const [newUserId] = await db('users').insert({
        username,
        email,
        password_hash: hashedPassword,
        first_name,
        last_name,
        role_id: finalRoleId,
        team_id: finalTeamId,
        is_active: true,
        created_at: new Date(),
        updated_at: new Date()
      }).returning('id');
      
      // Extract ID from result
      const userId = typeof newUserId === 'object' ? newUserId.id : newUserId;
      
      // Insert permissions if provided
      if (permissions.length > 0) {
        const permissionRecords = permissions.map(permission => ({
          user_id: userId,
          permission,
          granted_by: createdBy,
          granted_at: new Date()
        }));
        
        await db('user_permissions').insert(permissionRecords);
      }
      
      // Return user without password
      const newUser = await db('users')
        .select('users.id', 'users.username', 'users.email', 'users.first_name', 'users.last_name', 'roles.name as role', 'users.is_active', 'users.created_at')
        .leftJoin('roles', 'users.role_id', 'roles.id')
        .where('users.id', userId)
        .first();
        
      return newUser;
    } catch (error) {
      console.error('Error creating user:', error);
      throw error;
    }
  }
  
  static async getAllUsers() {
    try {
      const users = await db('users')
        .select(
          'users.id',
          'users.username', 
          'users.email',
          'users.first_name',
          'users.last_name',
          'roles.name as role',
          'teams.name as team',
          'users.is_active',
          'users.last_login',
          'users.created_at'
        )
        .leftJoin('roles', 'users.role_id', 'roles.id')
        .leftJoin('teams', 'users.team_id', 'teams.id')
        .orderBy('users.created_at', 'desc');
        
      // Get permissions for each user
      for (let user of users) {
        const permissions = await db('user_permissions')
          .select('permission')
          .where('user_id', user.id);
        user.permissions = permissions.map(p => p.permission);
        
        // No more hardcoded mappings here - return database names directly
      }
      
      return users;
    } catch (error) {
      console.error('Error fetching users:', error);
      throw error;
    }
  }
  
  // This endpoint (PUT /api/admin/users/:id) is legitimately for an
  // admin/manager to change another user's role/team, so unlike
  // UserService.updateUser (the self-service path), role_id/team_id are
  // allowed here - but only these specific columns, explicitly, and only
  // after verifying the referenced role/team actually exists. The previous
  // `...otherUpdates` spread accepted ANY key in the request body
  // (including things like `id`, `password_hash`, `created_at`) straight
  // into the update, and never validated role_id/team_id at all.
  static async updateUser(userId, updates, updatedBy) {
    try {
      const {
        password, permissions,
        username, email, first_name, last_name, department,
        role_id, team_id, is_active
      } = updates;

      const userUpdates = { updated_at: new Date() };
      if (username !== undefined) userUpdates.username = username;
      if (email !== undefined) userUpdates.email = email;
      if (first_name !== undefined) userUpdates.first_name = first_name;
      if (last_name !== undefined) userUpdates.last_name = last_name;
      if (department !== undefined) userUpdates.department = department;
      if (is_active !== undefined) userUpdates.is_active = is_active;

      if (role_id !== undefined) {
        const role = await db('roles').where('id', role_id).first();
        if (!role) {
          throw new Error('Role not found');
        }
        userUpdates.role_id = role_id;
      }

      if (team_id !== undefined) {
        if (team_id !== null) {
          const team = await db('teams').where('id', team_id).first();
          if (!team) {
            throw new Error('Team not found');
          }
        }
        userUpdates.team_id = team_id;
      }

      // Hash password if provided
      if (password) {
        userUpdates.password_hash = await bcrypt.hash(password, 10);
      }

      // Update user
      await db('users').where('id', userId).update(userUpdates);

      // Update permissions if provided
      if (permissions !== undefined) {
        await this.setUserPermissions(userId, permissions, updatedBy);
      }

      // Return updated user
      const updatedUser = await db('users')
        .select('users.id', 'users.username', 'users.email', 'roles.name as role', 'users.is_active', 'users.updated_at')
        .leftJoin('roles', 'users.role_id', 'roles.id')
        .where('users.id', userId)
        .first();

      const userPermissions = await db('user_permissions')
        .select('permission')
        .where('user_id', userId);
      updatedUser.permissions = userPermissions.map(p => p.permission);

      return updatedUser;
    } catch (error) {
      console.error('Error updating user:', error);
      throw error;
    }
  }

  // Shared by updateUser() and updateUserPermissions() - rejects any
  // permission string that isn't a real row in the `permissions` table.
  // Without this, `requirePermission('edit_users')`/`requirePermission('anything')`
  // could be satisfied for an arbitrary user simply by granting that exact
  // (possibly made-up) string here, since the auth middleware only checks
  // membership in user_permissions, not that the string is a recognized
  // permission.
  static async setUserPermissions(userId, permissions, grantedBy) {
    if (!Array.isArray(permissions)) {
      throw new Error('Permissions must be an array');
    }

    let validPermissionNames = [];
    if (permissions.length > 0) {
      const validRows = await db('permissions').whereIn('name', permissions).select('name');
      validPermissionNames = validRows.map(row => row.name);
      const invalid = permissions.filter(p => !validPermissionNames.includes(p));
      if (invalid.length > 0) {
        throw new Error(`Unknown permission(s): ${invalid.join(', ')}`);
      }
    }

    await db('user_permissions').where('user_id', userId).del();

    if (validPermissionNames.length > 0) {
      const permissionRecords = validPermissionNames.map(permission => ({
        user_id: userId,
        permission,
        granted_by: grantedBy || null,
        granted_at: new Date()
      }));

      await db('user_permissions').insert(permissionRecords);
    }
  }
  
  static async deleteUser(userId) {
    try {
      // Delete user permissions first
      await db('user_permissions').where('user_id', userId).del();
      
      // Delete user
      const deletedCount = await db('users').where('id', userId).del();
      
      if (deletedCount === 0) {
        throw new Error('User not found');
      }
      
      return { success: true, message: 'User deleted successfully' };
    } catch (error) {
      console.error('Error deleting user:', error);
      throw error;
    }
  }
  
  static async updateUserStatus(userId, isActive) {
    try {
      await db('users').where('id', userId).update({
        is_active: isActive,
        updated_at: new Date()
      });
      
      const user = await db('users')
        .select('id', 'username', 'email', 'is_active')
        .where('id', userId)
        .first();
        
      return user;
    } catch (error) {
      console.error('Error updating user status:', error);
      throw error;
    }
  }

  static async updateUserPermissions(userId, permissions, grantedBy = null) {
    try {
      await this.setUserPermissions(userId, permissions, grantedBy);
      return { success: true, message: 'Permissions updated successfully' };
    } catch (error) {
      console.error('Error updating user permissions:', error);
      throw error;
    }
  }

  static async toggleUserStatus(userId, isActive) {
    try {
      await db('users').where('id', userId).update({
        is_active: isActive,
        updated_at: new Date()
      });
      
      const user = await db('users')
        .select('id', 'username', 'email', 'is_active')
        .where('id', userId)
        .first();
        
      return user;
    } catch (error) {
      console.error('Error toggling user status:', error);
      throw error;
    }
  }
  
  static async getUserPermissions(userId) {
    try {
      const permissions = await db('user_permissions')
        .select('permission', 'granted_at', 'granted_by')
        .where('user_id', userId);
        
      return permissions;
    } catch (error) {
      console.error('Error fetching user permissions:', error);
      throw error;
    }
  }
  
  static async getRoles() {
    try {
      const roles = await db('roles').select('id', 'name', 'description').where('is_active', true);
      return roles;
    } catch (error) {
      console.error('Error fetching roles:', error);
      throw error;
    }
  }
  
  static async getAvailablePermissions() {
    try {
      // Previously returned a hardcoded list (edit_users, view_users,
      // system_admin, ...) that didn't match any row in the `permissions`
      // table - none of those strings actually correspond to what
      // requirePermission() checks. Selecting from the real table means
      // whatever the admin UI offers to grant is guaranteed to be a
      // permission that's actually defined and meaningful.
      const permissions = await db('permissions').select('name').orderBy('name');
      return permissions.map(p => p.name);
    } catch (error) {
      console.error('Error fetching permissions:', error);
      throw error;
    }
  }

  /**
   * Assign a sheet to specific users
   * @param {number} sheetId - Sheet ID
   * @param {Array} userIds - Array of user IDs to assign the sheet to
   * @param {number} assignedBy - User ID who is making the assignment
   * @returns {Object} Assignment results
   */
  static async assignSheetToUsers(sheetId, userIds, assignedBy) {
    try {
      console.log(`Assigning sheet ${sheetId} to users:`, userIds);
      
      // Verify the sheet exists
      const sheet = await db('sheets').where('id', sheetId).first();
      if (!sheet) {
        throw new Error(`Sheet with ID ${sheetId} not found`);
      }
      
      // Get valid users and their teams
      const users = await db('users')
        .select('users.id', 'users.username', 'users.team_id', 'teams.name as team_name')
        .leftJoin('teams', 'users.team_id', 'teams.id')
        .whereIn('users.id', userIds)
        .where('users.is_active', true);
      
      if (users.length === 0) {
        throw new Error('No valid users found for assignment');
      }
      
      const assignments = [];
      const teamSheetAssignments = new Map(); // Track team assignments to avoid duplicates
      
      for (const user of users) {
        try {
          // If user has a team, create team_sheet assignment (if not already exists)
          if (user.team_id) {
            if (!teamSheetAssignments.has(user.team_id)) {
              const existingTeamAssignment = await db('team_sheets')
                .where({
                  sheet_id: sheetId,
                  team_id: user.team_id
                })
                .first();
              
              if (!existingTeamAssignment) {
                const [teamAssignment] = await db('team_sheets')
                  .insert({
                    sheet_id: sheetId,
                    team_id: user.team_id,
                    status: 'assigned',
                    assigned_at: new Date(),
                    created_at: new Date(),
                    updated_at: new Date()
                  })
                  .returning('*');
                
                console.log(`Created team assignment for sheet ${sheetId} to team ${user.team_name}`);
                teamSheetAssignments.set(user.team_id, teamAssignment);
              } else {
                console.log(`Sheet ${sheetId} already assigned to team ${user.team_name}`);
                teamSheetAssignments.set(user.team_id, existingTeamAssignment);
              }
            }
          }
          
          // Track the assignment for the user
          assignments.push({
            user_id: user.id,
            username: user.username,
            team_id: user.team_id,
            team_name: user.team_name,
            assigned_via_team: !!user.team_id
          });
          
        } catch (assignmentError) {
          console.error(`Error creating assignment for user ${user.username}:`, assignmentError.message);
        }
      }
      
      // Update the sheet status to distributed if it wasn't already
      if (sheet.status !== 'distributed') {
        await db('sheets')
          .where('id', sheetId)
          .update({
            status: 'distributed',
            distributed_at: new Date(),
            updated_at: new Date()
          });
      }
      
      console.log(`Sheet ${sheetId} assigned to ${assignments.length} users across ${teamSheetAssignments.size} teams`);
      
      return {
        success: true,
        message: `Sheet assigned to ${assignments.length} users successfully`,
        assignments: assignments,
        usersAssigned: assignments.length,
        teamsInvolved: teamSheetAssignments.size,
        teamAssignments: Array.from(teamSheetAssignments.values())
      };
      
    } catch (error) {
      console.error('Error assigning sheet to users:', error);
      throw new Error(`Failed to assign sheet to users: ${error.message}`);
    }
  }

  static async getTeams() {
    try {
      const teams = await db('teams').select('id', 'name', 'description').where('is_active', true);
      return teams;
    } catch (error) {
      console.error('Error fetching teams:', error);
      throw error;
    }
  }
}

module.exports = UserManagementService;
