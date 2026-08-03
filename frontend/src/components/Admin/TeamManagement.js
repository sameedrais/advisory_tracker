// Team Management Dashboard Component for Admin Users
import React, { useState, useEffect } from 'react';
import { toast } from 'react-toastify';
import apiClient from '../../services/api';
import TeamProductsModal from './TeamProductsModal';
import TeamMembersModal from './TeamMembersModal';
import LoadingSpinner from '../common/LoadingSpinner';
import EmptyState from '../common/EmptyState';
import PageHeader from '../common/PageHeader';
import './TeamManagement.css';

const TeamManagement = () => {
  const [teamStats, setTeamStats] = useState([]);
  const [realTeams, setRealTeams] = useState([]);
  const [users, setUsers] = useState([]);
  const [loading, setLoading] = useState(true);
  const [showUserAssignment, setShowUserAssignment] = useState(false);
  const [selectedUser, setSelectedUser] = useState('');
  const [newTeam, setNewTeam] = useState('');
  const [productsModalTeam, setProductsModalTeam] = useState(null);
  const [membersModalTeam, setMembersModalTeam] = useState(null);

  useEffect(() => {
    fetchTeamData();
    fetchUsers();
  }, []);

  const [activeTeams, setActiveTeams] = useState([]);

  const fetchTeamData = async () => {
    try {
      setLoading(true);

      // Fetch the authoritative team list (includes teams with no
      // sheet_entries yet, e.g. newly created Cyber Security/Networking/IT/SCADA-OT)
      const teamsResponse = await apiClient.get('/teams/active');
      const teams = Array.isArray(teamsResponse.data) ? teamsResponse.data : [];
      setRealTeams(teams);

      // Fetch team statistics (total/completed/pending entries, sourced
      // from team_sheets + sheet_responses - see SheetEntryService.getAllTeamStats)
      const statsResponse = await apiClient.get('/admin/teams/stats');
      const stats = Array.isArray(statsResponse.data) ? statsResponse.data : [];
      setTeamStats(stats);

      // Set operational teams dynamically from the real team list
      setActiveTeams(teams.map(t => String(t.name).trim()));

    } catch (error) {
      console.error('Error fetching team data:', error);
      toast.error('Failed to fetch team data');
      // Set default empty values on error
      setRealTeams([]);
      setTeamStats([]);
    } finally {
      setLoading(false);
    }
  };

  const fetchUsers = async () => {
    try {
      const response = await apiClient.get('/admin/users');
      setUsers(response.data);
    } catch (error) {
      console.error('Error fetching users:', error);
      toast.error('Failed to fetch users');
    }
  };

  const assignUserToTeam = async () => {
    if (!selectedUser || !newTeam) {
      toast.error('Please select both user and team');
      return;
    }

    try {
      await apiClient.patch(`/admin/users/${selectedUser}/team`, { team: newTeam });
      toast.success('User assigned to team successfully!');
      await fetchUsers();
      setSelectedUser('');
      setNewTeam('');
      setShowUserAssignment(false);
    } catch (error) {
      console.error('Error assigning user to team:', error);
      toast.error('Failed to assign user to team');
    }
  };

  const getTeamColor = (teamId) => {
    // Keyed by team.id (unique) rather than name length - several real team
    // names are the same length (Distribution/Transmission both 12,
    // Generation/Networking both 10), which collided on the same color.
    const colors = ['#007bff', '#28a745', '#ffc107', '#dc3545', '#6c757d', '#17a2b8', '#6f42c1'];
    return colors[teamId % colors.length];
  };

  // Team lead is just the team's member whose role is 'team_lead' (seeded
  // role, see backend/seeds/001_default_roles_permissions.js) - no separate
  // "lead" field/endpoint exists, so this is derived from the same /admin/users
  // list already loaded for assignment, rather than fetched again per team.
  const getTeamMembers = (teamName) => {
    // Matches the trimming the old team-list-derived filter used
    // (see activeTeams above) - team.name isn't guaranteed whitespace-clean.
    const normalizedName = String(teamName || '').trim();
    const members = Array.isArray(users) ? users.filter(user => user.team === normalizedName) : [];
    const lead = members.find(user => user.role === 'team_lead') || null;
    return { members, lead };
  };

  if (loading) {
    return (
      <div className="team-management-loading">
        <LoadingSpinner label="Loading team data..." size="lg" />
      </div>
    );
  }

  return (
    <div className="team-management">
      <PageHeader
        icon="fas fa-sitemap"
        title="Team Management Dashboard"
        subtitle="Assign users to teams and manage each team's product/vendor visibility"
        actions={(
          <>
            <button
              className="btn btn-primary"
              onClick={() => setShowUserAssignment(!showUserAssignment)}
            >
              Assign Users to Teams
            </button>
            <button
              className="btn btn-secondary"
              onClick={fetchTeamData}
            >
              Refresh Data
            </button>
          </>
        )}
      />

      {/* User Assignment Panel */}
      {showUserAssignment && (
        <div className="user-assignment-panel">
          <h3>Assign User to Team</h3>
          <div className="assignment-form">
            <select 
              value={selectedUser} 
              onChange={(e) => setSelectedUser(e.target.value)}
              className="form-select"
            >
              <option value="">Select User</option>
              {users.map(user => (
                <option key={user.id} value={user.id}>
                  {user.first_name} {user.last_name} ({user.username}) - Current: {user.team || 'None'}
                </option>
              ))}
            </select>
            <select 
              value={newTeam} 
              onChange={(e) => setNewTeam(e.target.value)}
              className="form-select"
            >
              <option value="">Select Team</option>
              {activeTeams.map(team => (
                <option key={team} value={team}>
                  {team.charAt(0).toUpperCase() + team.slice(1)} Team
                </option>
              ))}
            </select>
            <button 
              className="btn btn-success"
              onClick={assignUserToTeam}
              disabled={!selectedUser || !newTeam}
            >
              Assign to Team
            </button>
          </div>
        </div>
      )}

      {/* Team Statistics Cards */}
      <div className="team-stats-grid">
        {Array.isArray(realTeams) && realTeams.length > 0 ? (
          realTeams.map(team => {
            const stat = teamStats.find(
              s => (s.team_name || '').toLowerCase() === team.name.toLowerCase()
            ) || {};
            const totalEntries = stat.total_entries || 0;
            const completedEntries = stat.completed_entries || 0;
            const pendingEntries = stat.pending_entries || 0;
            const { members: teamMembers, lead: teamLead } = getTeamMembers(team.name);

            return (
              <div key={team.id} className="team-stat-card">
                <div
                  className="team-header"
                  style={{ borderTopColor: getTeamColor(team.id) }}
                >
                  <h3>{team.name} Team</h3>
                  <div className="team-badge" style={{ backgroundColor: getTeamColor(team.id) }}>
                    {teamMembers.length} users
                  </div>
                </div>

                <div className="team-lead-row">
                  {teamLead ? (
                    <>
                      <span className="team-lead-avatar">
                        {`${(teamLead.first_name || '').charAt(0)}${(teamLead.last_name || '').charAt(0)}`.toUpperCase()}
                      </span>
                      <div className="team-lead-info">
                        <span className="team-lead-name">{teamLead.first_name} {teamLead.last_name}</span>
                        <span className="team-lead-tag">Team Lead</span>
                      </div>
                    </>
                  ) : (
                    <span className="team-lead-empty">
                      <i className="fas fa-user-slash"></i> No team lead assigned
                    </span>
                  )}
                </div>

                <div className="stat-row">
                  <div className="stat-item">
                    <span className="stat-label">Total Entries</span>
                    <span className="stat-value">{totalEntries}</span>
                  </div>
                  <div className="stat-item">
                    <span className="stat-label">Completed</span>
                    <span className="stat-value text-success">{completedEntries}</span>
                  </div>
                  <div className="stat-item">
                    <span className="stat-label">Pending</span>
                    <span className="stat-value text-warning">{pendingEntries}</span>
                  </div>
                </div>

                <div className="progress-section">
                  <div className="progress-label">
                    Entries: {completedEntries}/{totalEntries}
                  </div>
                </div>

                <div className="team-card-actions">
                  <button
                    className="btn btn-outline"
                    onClick={() => setProductsModalTeam(team)}
                  >
                    <i className="fas fa-boxes"></i>
                    Manage Products
                  </button>
                  <button
                    className="btn btn-outline"
                    onClick={() => setMembersModalTeam(team)}
                  >
                    <i className="fas fa-users"></i>
                    View Members ({teamMembers.length})
                  </button>
                </div>
              </div>
            );
          })
        ) : (
          <div className="no-team-stats">
            <EmptyState
              icon="fas fa-info-circle"
              title="No teams available"
              message="Team data may still be loading, or there might be an issue reaching the API."
            />
          </div>
        )}
      </div>

      {productsModalTeam && (
        <TeamProductsModal
          team={productsModalTeam}
          onClose={() => setProductsModalTeam(null)}
          onSaveSuccess={fetchTeamData}
        />
      )}

      {membersModalTeam && (
        <TeamMembersModal
          team={membersModalTeam}
          members={getTeamMembers(membersModalTeam.name).members}
          onClose={() => setMembersModalTeam(null)}
        />
      )}
    </div>
  );
};

export default TeamManagement;
