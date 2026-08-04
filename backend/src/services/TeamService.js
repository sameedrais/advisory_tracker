const Team = require('../models/Team');
const db = require('../config/db');

class TeamService {
  static async getAllTeams() {
    return await Team.findAll();
  }

  static async getActiveTeams() {
    return await Team.findActiveTeams();
  }

  static async getTeamById(id) {
    const team = await Team.findById(id);
    if (!team) {
      throw new Error('Team not found');
    }
    return team;
  }

  /**
   * Get all active teams from database
   */
  static async getOperationalTeams() {
    const teams = await Team.findActiveTeams();
    return teams.map(t => t.name.toLowerCase());
  }

  /**
   * Get operational teams from database
   */
  static async getOperationalTeamsFromDB() {
    const teams = await db('teams')
      .whereIn('name', ['generation', 'distribution', 'transmission'])
      .select('*')
      .orderBy('name', 'asc');
    
    return teams;
  }

  /**
   * Get users by team name
   */
  static async getUsersByTeamName(teamName) {
    return await db('users')
      .leftJoin('roles', 'users.role_id', 'roles.id')
      .select(
        'users.id',
        'users.first_name', 
        'users.last_name',
        'users.email',
        'users.team',
        'users.is_active',
        'roles.name as role_name'
      )
      .where('users.team', teamName)
      .where('users.is_active', true);
  }

  /**
   * Get team statistics with entry counts
   */
  static async getTeamStatsWithEntries() {
    try {
      // Get user counts per team
      const userStats = await db('users')
        .select('team')
        .count('* as user_count')
        .where('is_active', true)
        .groupBy('team');

      // Get entry counts per team
      const entryStats = await db('sheet_entries')
        .select('assigned_team as team')
        .count('* as entry_count')
        .whereNotNull('assigned_team')
        .groupBy('assigned_team');

      // Get all active team definitions
      const teams = await Team.findActiveTeams();

      // Combine statistics
      const teamStats = teams.map(team => {
        const userStat = userStats.find(s => s.team === team.name);
        const entryStat = entryStats.find(s => s.team === team.name);
        
        return {
          ...team,
          user_count: userStat ? parseInt(userStat.user_count) : 0,
          entry_count: entryStat ? parseInt(entryStat.entry_count) : 0
        };
      });

      return teamStats;
    } catch (error) {
      console.error('Error getting team statistics:', error);
      throw new Error('Failed to retrieve team statistics');
    }
  }

  static async createTeam(teamData) {
    // Check if team with same name already exists
    const existingTeam = await Team.findByName(teamData.name);
    if (existingTeam) {
      throw new Error('Team with this name already exists');
    }

    // Wrote `status: 'active'`, but the teams table has no status column - it
    // uses is_active - so every attempt to create a team failed with
    // 'column "status" of relation "teams" does not exist'. Team creation had
    // never worked from the admin UI.
    const { status, ...rest } = teamData;
    return await Team.create({
      ...rest,
      is_active: true
    });
  }

  static async updateTeam(id, teamData) {
    // Check if team exists
    const existingTeam = await Team.findById(id);
    if (!existingTeam) {
      throw new Error('Team not found');
    }

    // Check if name is being changed and if new name conflicts
    if (teamData.name && teamData.name !== existingTeam.name) {
      const conflictingTeam = await Team.findByName(teamData.name);
      if (conflictingTeam) {
        throw new Error('Team with this name already exists');
      }
    }

    return await Team.update(id, teamData);
  }

  static async deleteTeam(id) {
    // Check if team exists
    const existingTeam = await Team.findById(id);
    if (!existingTeam) {
      throw new Error('Team not found');
    }

    // Check if team has members
    const members = await Team.getTeamMembers(id);
    if (members.length > 0) {
      throw new Error('Cannot delete team that has members');
    }

    return await Team.delete(id);
  }

  static async getTeamMembers(teamId) {
    // Verify team exists
    const team = await Team.findById(teamId);
    if (!team) {
      throw new Error('Team not found');
    }

    return await Team.getTeamMembers(teamId);
  }

  static async addMemberToTeam(userId, teamId) {
    // Verify team exists
    const team = await Team.findById(teamId);
    if (!team) {
      throw new Error('Team not found');
    }

    // Verify user exists
    const User = require('../models/User');
    const user = await User.findById(userId);
    if (!user) {
      throw new Error('User not found');
    }

    return await Team.addMemberToTeam(userId, teamId);
  }

  static async removeMemberFromTeam(userId) {
    // Verify user exists
    const User = require('../models/User');
    const user = await User.findById(userId);
    if (!user) {
      throw new Error('User not found');
    }

    return await Team.removeMemberFromTeam(userId);
  }

  /**
   * Get the products a team owns/uses (for advisory-visibility filtering).
   */
  static async getTeamProducts(teamId) {
    const team = await Team.findById(teamId);
    if (!team) {
      throw new Error('Team not found');
    }

    return await db('team_products')
      .join('products', 'team_products.product_id', 'products.id')
      .leftJoin('vendors', 'products.vendor_id', 'vendors.id')
      .where('team_products.team_id', teamId)
      .select('products.id', 'products.name', 'products.vendor_id', 'products.version', 'vendors.name as vendor_name')
      .orderBy('vendors.name', 'asc')
      .orderBy('products.name', 'asc');
  }

  /**
   * Replace a team's full product list (used by the admin "Manage Products" UI).
   */
  static async setTeamProducts(teamId, productIds) {
    const team = await Team.findById(teamId);
    if (!team) {
      throw new Error('Team not found');
    }

    const ids = Array.isArray(productIds) ? productIds.map((id) => parseInt(id, 10)).filter(Boolean) : [];

    await db.transaction(async (trx) => {
      await trx('team_products').where('team_id', teamId).del();
      if (ids.length > 0) {
        await trx('team_products').insert(ids.map((productId) => ({ team_id: teamId, product_id: productId })));
      }
    });

    return this.getTeamProducts(teamId);
  }

  static async initializeDefaultTeams() {
    const defaultTeams = [
      {
        name: 'Distribution',
        description: 'Distribution team responsible for distribution-related advisory sheets',
        status: 'active'
      },
      {
        name: 'Transmission',
        description: 'Transmission team responsible for transmission-related advisory sheets',
        status: 'active'
      },
      {
        name: 'General',
        description: 'General team responsible for general advisory sheets',
        status: 'active'
      }
    ];

    const createdTeams = [];
    for (const teamData of defaultTeams) {
      try {
        const existingTeam = await Team.findByName(teamData.name);
        if (!existingTeam) {
          const team = await Team.create(teamData);
          createdTeams.push(team);
        }
      } catch (error) {
        console.error(`Error creating team ${teamData.name}:`, error.message);
      }
    }

    return createdTeams;
  }
}

module.exports = TeamService;
