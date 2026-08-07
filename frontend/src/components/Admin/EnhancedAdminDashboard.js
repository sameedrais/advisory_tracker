import React, { useState, useEffect } from 'react';
import { Link } from 'react-router-dom';
import { toast } from 'react-toastify';
import { Chart as ChartJS, ArcElement, BarElement, CategoryScale, LinearScale, Tooltip, Legend } from 'chart.js';
import { Pie, Bar } from 'react-chartjs-2';
import sheetService from '../../services/sheetService';
import userService from '../../services/userService';
import apiClient from '../../services/api';
import CISAReportGenerator from './CISAReportGenerator';
import PageHeader from '../common/PageHeader';
import LoadingSpinner from '../common/LoadingSpinner';
import Modal from '../common/Modal';
import '../common/DashboardWidgets.css';
import './EnhancedAdminDashboard.css';

ChartJS.register(ArcElement, BarElement, CategoryScale, LinearScale, Tooltip, Legend);

const RISK_COLORS = {
  Critical: '#dc3545',
  High: '#ff6b6b',
  Medium: '#feca57',
  Low: '#48dbfb'
};

const TEAM_BAR_COLORS = ['#3b82f6', '#16a34a', '#ea580c', '#8b5cf6', '#0891b2', '#dc2626', '#65a30d'];

const EnhancedAdminDashboard = ({ user }) => {
  const [stats, setStats] = useState({
    totalSheets: 0,
    totalEntries: 0,
    totalTeams: 0,
    totalUsers: 0,
    totalVendors: 0,
    totalProducts: 0,
    completedSheets: 0,
    pendingSheets: 0,
    inProgressSheets: 0,
    totalAssignments: 0
  });
  const [dashboardData, setDashboardData] = useState({
    vendors: { total: 0, top: [] },
    products: { total: 0, top: [] },
    risks: [],
    statuses: []
  });
  const [recentSheets, setRecentSheets] = useState([]);
  const [riskOverview, setRiskOverview] = useState([]);
  const [advisoriesByTeam, setAdvisoriesByTeam] = useState([]);
  const [systemHealth, setSystemHealth] = useState({
    databaseStatus: 'healthy',
    apiStatus: 'healthy',
    storageUsage: 45
  });
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [showCISAGenerator, setShowCISAGenerator] = useState(false);
  const [sendingReminders, setSendingReminders] = useState(false);
  const [reminderPreview, setReminderPreview] = useState(null);


  useEffect(() => {
    loadDashboardData();

    // Keep charts/counters in sync as teams update patching status elsewhere.
    const refreshInterval = setInterval(() => loadDashboardData({ silent: true }), 30000);
    const onFocus = () => loadDashboardData({ silent: true });
    window.addEventListener('focus', onFocus);

    return () => {
      clearInterval(refreshInterval);
      window.removeEventListener('focus', onFocus);
    };
  }, []);

  const fetchDashboardStats = async () => {
    try {
      const response = await apiClient.get('/dashboard/stats');
      const data = response.data;
      setDashboardData(data);
      return data;
    } catch (error) {
      console.error('Error fetching dashboard stats:', error);
    }
    return null;
  };

  const loadDashboardData = async ({ silent = false } = {}) => {
    try {
      if (!silent) setLoading(true);

      // Load dashboard statistics from new API
      const dashboardStats = await fetchDashboardStats();

      // Load existing statistics
      const [sheets, entries, users] = await Promise.all([
        sheetService.getAllSheets(),
        sheetService.getAllEntries(),
        userService.getAllUsers()
      ]);

      // Risk Overview + Advisories-by-Team are scoped to products the
      // company actually uses (via team_products), unlike the raw CISA feed.
      const [riskOverviewRes, advisoriesByTeamRes] = await Promise.all([
        apiClient.get('/dashboard/risk-overview'),
        apiClient.get('/dashboard/advisories-by-team')
      ]);
      setRiskOverview(riskOverviewRes.data || []);
      setAdvisoriesByTeam(advisoriesByTeamRes.data || []);

      // team_sheets.status is what actually moves (assigned -> in_progress ->
      // completed) as a team works through its patching; sheets.status is set
      // once at upload/distribute time and never transitions, so it can't be
      // used to show live per-team progress.
      const teamSheetProgressCounts = (dashboardStats?.teamSheetProgress || []).reduce((acc, row) => {
        const status = row.status?.toLowerCase();
        if (status === 'completed') acc.completed += row.count;
        else if (status === 'in_progress') acc.inProgress += row.count;
        else acc.pending += row.count; // 'assigned' or anything unrecognized
        return acc;
      }, { completed: 0, inProgress: 0, pending: 0 });

      const updatedStats = {
        totalSheets: sheets.length,
        totalEntries: entries.length,
        totalUsers: users.length,
        totalTeams: [...new Set(users.filter(u => u.team_name).map(u => u.team_name))].length,
        totalVendors: dashboardStats?.summary?.totalVendors || 0,
        totalProducts: dashboardStats?.summary?.totalProducts || 0,
        completedSheets: teamSheetProgressCounts.completed,
        pendingSheets: teamSheetProgressCounts.pending,
        inProgressSheets: teamSheetProgressCounts.inProgress,
        totalAssignments: teamSheetProgressCounts.completed + teamSheetProgressCounts.inProgress + teamSheetProgressCounts.pending
      };

      console.log('📊 Setting stats:', updatedStats);
      console.log('🏪 Vendors from API:', dashboardStats?.summary?.totalVendors);
      console.log('📦 Products from API:', dashboardStats?.summary?.totalProducts);
      
      setStats(updatedStats);

      // Get recent sheets
      setRecentSheets(sheets.slice(0, 5));

    } catch (error) {
      console.error('Failed to load dashboard data:', error);
      setError('Failed to load dashboard data');
    } finally {
      setLoading(false);
    }
  };

  const getProgressPercentage = (completed, total) => {
    return total > 0 ? Math.round((completed / total) * 100) : 0;
  };

  // Step 1 of the reminder flow: evaluate overdue sheets / overdue patching /
  // incomplete compensatory controls WITHOUT sending anything, and show the
  // admin exactly who would be emailed. Sending is irreversible and hits every
  // affected team member at once, so it always goes through this preview.
  // Longer timeout than apiClient's default 10s - the checks scan every sheet.
  const handlePreviewReminders = async () => {
    setSendingReminders(true);
    try {
      const response = await apiClient.post('/admin/reminders/run', { dryRun: true }, { timeout: 120000 });
      setReminderPreview(response.data.summary);
    } catch (error) {
      toast.error(error.response?.data?.error || 'Failed to check for outstanding items');
    } finally {
      setSendingReminders(false);
    }
  };

  // Step 2: the admin confirmed the preview - actually send.
  const handleConfirmSendReminders = async () => {
    setSendingReminders(true);
    try {
      const response = await apiClient.post('/admin/reminders/run', { dryRun: false }, { timeout: 120000 });
      const { summary } = response.data;
      setReminderPreview(null);

      toast.success(`Sent reminder emails to ${summary.recipients.emailsSent} of ${summary.recipients.totalEligible} people.`);
      if (summary.recipients.emailsFailed > 0) {
        toast.error(`${summary.recipients.emailsFailed} email(s) failed to send - check server logs.`);
      }
    } catch (error) {
      // The request may have timed out while the server kept sending, so do
      // not imply nothing happened.
      toast.error(error.response?.data?.error || 'Send failed or timed out - check server logs before retrying.');
    } finally {
      setSendingReminders(false);
    }
  };

  const getRiskPieChartData = () => {
    const labels = riskOverview.map(r => r.level);
    const data = riskOverview.map(r => r.count);
    const colors = labels.map(label => RISK_COLORS[label] || '#6c757d');

    return {
      labels,
      datasets: [{
        label: 'Advisories by Risk Level',
        data,
        backgroundColor: colors,
        borderColor: '#ffffff',
        borderWidth: 2,
        hoverOffset: 8
      }]
    };
  };

  const getAdvisoriesByTeamChartData = () => {
    return {
      labels: advisoriesByTeam.map(t => t.teamName),
      datasets: [{
        label: 'Company-Relevant Advisories',
        data: advisoriesByTeam.map(t => t.count),
        backgroundColor: advisoriesByTeam.map((_, i) => TEAM_BAR_COLORS[i % TEAM_BAR_COLORS.length]),
        borderRadius: 6,
        maxBarThickness: 40
      }]
    };
  };

  const pieChartOptions = {
    responsive: true,
    maintainAspectRatio: false,
    plugins: {
      legend: {
        position: 'bottom',
        labels: { padding: 16, usePointStyle: true, font: { size: 12, weight: '500' } }
      },
      tooltip: {
        callbacks: {
          label: (context) => {
            const value = context.parsed;
            const total = context.dataset.data.reduce((a, b) => a + b, 0);
            const pct = total > 0 ? ((value / total) * 100).toFixed(1) : 0;
            return `${context.label}: ${value} (${pct}%)`;
          }
        }
      }
    }
  };

  const barChartOptions = {
    responsive: true,
    maintainAspectRatio: false,
    plugins: {
      legend: { display: false },
      tooltip: {
        callbacks: {
          label: (context) => `${context.parsed.y} advisor${context.parsed.y === 1 ? 'y' : 'ies'}`
        }
      }
    },
    scales: {
      y: { beginAtZero: true, ticks: { precision: 0 } }
    }
  };

  const totalRiskEntries = riskOverview.reduce((sum, r) => sum + r.count, 0);

  if (loading) {
    return (
      <div className="dashboard-page">
        <div className="loading-container">
          <LoadingSpinner label="Loading dashboard..." size="lg" />
        </div>
      </div>
    );
  }

  return (
    <div className="dashboard-page">
      {/* Header */}
      <PageHeader
        icon="fas fa-tachometer-alt"
        title="Admin Dashboard"
        subtitle={`Welcome back, ${user?.first_name || user?.email}`}
        actions={(
          <>
            <Link to="/upload" className="btn btn-primary">
              <i className="fas fa-upload me-2"></i>Upload Sheet
            </Link>
            <Link to="/admin/users" className="btn btn-outline-primary">
              <i className="fas fa-users me-2"></i>Manage Users
            </Link>
          </>
        )}
      />

      {error && (
        <div className="alert alert-danger mb-4">
          <i className="fas fa-exclamation-triangle me-2"></i>
          {error}
        </div>
      )}

      {/* Key Metrics Cards */}
      <div className="metrics-grid">
        <div className="metric-card primary">
          <div className="metric-icon">
            <i className="fas fa-database"></i>
          </div>
          <div className="metric-content">
            <h3>{stats.totalEntries}</h3>
            <p>Total Entries</p>
          </div>
        </div>

        <div className="metric-card success">
          <div className="metric-icon">
            <i className="fas fa-file-alt"></i>
          </div>
          <div className="metric-content">
            <h3>{stats.totalSheets}</h3>
            <p>Total Sheets</p>
          </div>
        </div>

        <div className="metric-card info">
          <div className="metric-icon">
            <i className="fas fa-building"></i>
          </div>
          <div className="metric-content">
            <h3>{stats.totalVendors}</h3>
            <p>Vendors</p>
          </div>
        </div>

        <div className="metric-card warning">
          <div className="metric-icon">
            <i className="fas fa-boxes"></i>
          </div>
          <div className="metric-content">
            <h3>{stats.totalProducts}</h3>
            <p>Products</p>
          </div>
        </div>
      </div>

      {/* Risk Overview */}
      <div className="section-grid">
        <div className="risk-overview">
          <div className="section-header">
            <h3>Risk Overview</h3>
            <span className="status-badge healthy">{totalRiskEntries} Total</span>
          </div>
          <p className="text-muted" style={{ marginTop: '-12px', marginBottom: '16px', fontSize: '0.85rem' }}>
            Advisories affecting products actually installed/used in the company
          </p>

          {totalRiskEntries > 0 ? (
            <div style={{ height: '280px' }}>
              <Pie data={getRiskPieChartData()} options={pieChartOptions} />
            </div>
          ) : (
            <div className="no-data">
              <i className="fas fa-shield-alt"></i>
              <p>No company-relevant advisories found yet</p>
            </div>
          )}
        </div>

        <div className="system-health">
          <div className="section-header">
            <h3>Advisories by Team</h3>
            <span className="status-badge healthy">{advisoriesByTeam.length} Teams</span>
          </div>
          <p className="text-muted" style={{ marginTop: '-12px', marginBottom: '16px', fontSize: '0.85rem' }}>
            Count of relevant advisories per team, based on each team's product inventory
          </p>

          {advisoriesByTeam.length > 0 ? (
            <div style={{ height: '280px' }}>
              <Bar data={getAdvisoriesByTeamChartData()} options={barChartOptions} />
            </div>
          ) : (
            <div className="no-data">
              <i className="fas fa-users"></i>
              <p>No team product mappings yet</p>
            </div>
          )}
        </div>
      </div>

      {/* Sheet Progress */}
      <div className="section-grid">
        <div className="sheet-progress">
          <div className="section-header">
            <h3>Sheet Progress</h3>
            <Link to="/admin/team-sheets" className="btn btn-sm btn-outline-primary">View Details</Link>
          </div>
          <div className="progress-stats">
            <div className="progress-item">
              <div className="progress-circle completed">
                <span>{getProgressPercentage(stats.completedSheets, stats.totalAssignments)}%</span>
              </div>
              <div className="progress-info">
                <h4>{stats.completedSheets}</h4>
                <p>Completed</p>
              </div>
            </div>
            <div className="progress-item">
              <div className="progress-circle in-progress">
                <span>{getProgressPercentage(stats.inProgressSheets, stats.totalAssignments)}%</span>
              </div>
              <div className="progress-info">
                <h4>{stats.inProgressSheets}</h4>
                <p>In Progress</p>
              </div>
            </div>
            <div className="progress-item">
              <div className="progress-circle pending">
                <span>{getProgressPercentage(stats.pendingSheets, stats.totalAssignments)}%</span>
              </div>
              <div className="progress-info">
                <h4>{stats.pendingSheets}</h4>
                <p>Pending</p>
              </div>
            </div>
          </div>
        </div>

        {/* Recent Sheets */}
        <div className="recent-sheets">
          <div className="section-header">
            <h3>Recent Sheets</h3>
            <Link to="/upload" className="btn btn-sm btn-primary">
              <i className="fas fa-plus me-1"></i>Add New
            </Link>
          </div>
          <div className="sheets-list">
            {recentSheets.length > 0 ? (
              recentSheets.map(sheet => (
                <div key={sheet.id} className="sheet-item">
                  <div className="sheet-info">
                    <h5>{sheet.title || 'Untitled Sheet'}</h5>
                    <p>{new Date(sheet.created_at).toLocaleDateString()}</p>
                  </div>
                  <div className="sheet-status">
                    <span className={`status-badge ${sheet.status || 'pending'}`}>
                      {sheet.status || 'pending'}
                    </span>
                  </div>
                </div>
              ))
            ) : (
              <div className="no-data">
                <i className="fas fa-inbox"></i>
                <p>No sheets uploaded yet</p>
              </div>
            )}
          </div>
        </div>
      </div>

      {/* Vendor & Product Insights */}
      {dashboardData && (dashboardData.vendors.top.length > 0 || dashboardData.products.top.length > 0) && (
        <div className="section-grid">
          {/* Top Vendors */}
          {dashboardData.vendors.top.length > 0 && (
            <div className="system-health">
              <div className="section-header">
                <h3>Top Vendors</h3>
                <span className="status-badge healthy">
                  {dashboardData.vendors.total} Total
                </span>
              </div>
              <div className="health-metrics">
                {dashboardData.vendors.top.slice(0, 5).map((vendor, index) => (
                  <div key={index} className="health-item">
                    <span className="health-label">{vendor.name}</span>
                    <div className="progress-container">
                      <div className="progress-bar">
                        <div 
                          className="progress-fill" 
                          style={{ 
                            width: `${Math.min((vendor.entries / dashboardData.vendors.top[0].entries) * 100, 100)}%` 
                          }}
                        ></div>
                      </div>
                      <span className="progress-text">{vendor.entries}</span>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* Top Products */}
          {dashboardData.products.top.length > 0 && (
            <div className="system-health">
              <div className="section-header">
                <h3>Top Products</h3>
                <span className="status-badge healthy">
                  {dashboardData.products.total} Total
                </span>
              </div>
              <div className="health-metrics">
                {dashboardData.products.top.slice(0, 5).map((product, index) => (
                  <div key={index} className="health-item">
                    <span className="health-label" title={product.name}>
                      {product.name.length > 30 ? product.name.substring(0, 30) + '...' : product.name}
                    </span>
                    <div className="progress-container">
                      <div className="progress-bar">
                        <div 
                          className="progress-fill" 
                          style={{ 
                            width: `${Math.min((product.entries / dashboardData.products.top[0].entries) * 100, 100)}%` 
                          }}
                        ></div>
                      </div>
                      <span className="progress-text">{product.entries}</span>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>
      )}

      {/* Quick Actions */}
      <div className="quick-actions">
        <h3>Quick Actions</h3>
        <div className="actions-grid">
          <Link to="/upload" className="action-card">
            <i className="fas fa-upload"></i>
            <span>Upload Sheet</span>
          </Link>
          <Link to="/admin/users" className="action-card">
            <i className="fas fa-user-plus"></i>
            <span>Add User</span>
          </Link>
          <button 
            onClick={() => setShowCISAGenerator(!showCISAGenerator)}
            className={`action-card action-button ${showCISAGenerator ? 'active' : ''}`}
          >
            <i className="fas fa-shield-alt"></i>
            <span>CISA Reports</span>
          </button>
          <Link to="/admin/team-sheets" className="action-card">
            <i className="fas fa-chart-bar"></i>
            <span>Team Reports</span>
          </Link>
          <button
            onClick={handlePreviewReminders}
            className="action-card action-button"
            disabled={sendingReminders}
          >
            {sendingReminders ? (
              <>
                <span className="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>
                <span>Checking...</span>
              </>
            ) : (
              <>
                <i className="fas fa-bell"></i>
                <span>Send Reminder Emails</span>
              </>
            )}
          </button>

        </div>
      </div>

      {/* CISA Report Generator */}
      {console.log('Rendering CISA Generator section, showCISAGenerator:', showCISAGenerator)}
      {showCISAGenerator && (
        <div className="cisa-generator-section">
          <div className="section-header">
            <h3>
              <i className="fas fa-shield-alt me-2"></i>
              CISA Advisory Report Generator
            </h3>
            <button 
              onClick={() => setShowCISAGenerator(false)}
              className="btn btn-outline-secondary btn-sm"
            >
              <i className="fas fa-times"></i>
            </button>
          </div>
          <CISAReportGenerator />
        </div>
      )}

      {/* Confirmation step before an irreversible bulk send: shows exactly who
          would be emailed and why, so a misclick can't mail the whole company. */}
      {reminderPreview && (
        <Modal
          title="Send Reminder Emails"
          subtitle={
            reminderPreview.recipients.totalEligible > 0
              ? 'Review who will be emailed, then confirm. Emails cannot be recalled.'
              : 'Nothing to send right now.'
          }
          size="lg"
          onClose={() => setReminderPreview(null)}
          footer={
            <>
              <button
                className="btn btn-outline-secondary"
                onClick={() => setReminderPreview(null)}
                disabled={sendingReminders}
              >
                {reminderPreview.recipients.totalEligible > 0 ? 'Cancel' : 'Close'}
              </button>
              {reminderPreview.recipients.totalEligible > 0 && (
                <button
                  className="btn btn-primary"
                  onClick={handleConfirmSendReminders}
                  disabled={sendingReminders}
                >
                  {sendingReminders ? (
                    <>
                      <span className="spinner-border spinner-border-sm me-1" role="status" aria-hidden="true"></span>
                      Sending...
                    </>
                  ) : (
                    <>
                      <i className="fas fa-paper-plane me-1"></i>
                      Send to {reminderPreview.recipients.totalEligible} {reminderPreview.recipients.totalEligible === 1 ? 'Person' : 'People'}
                    </>
                  )}
                </button>
              )}
            </>
          }
        >
          {reminderPreview.recipients.totalEligible === 0 ? (
            <p className="mb-0">
              No outstanding items were found, so nobody needs a reminder right now.
            </p>
          ) : (
            <>
              <div className="reminder-preview-stats">
                <div><strong>{reminderPreview.issues.sheetOverdue.count}</strong> sheet(s) not started
                  {' '}<span className="text-muted">across {reminderPreview.issues.sheetOverdue.teamsFlagged} team(s)</span></div>
                <div><strong>{reminderPreview.issues.patchingOverdue.entriesFlagged}</strong> patching overdue</div>
                <div><strong>{reminderPreview.issues.compensatoryIncomplete.entriesFlagged}</strong> compensatory controls incomplete</div>
              </div>

              {(reminderPreview.recipients.skippedNoEmail > 0 || reminderPreview.recipients.teamsWithNoActiveMembers > 0) && (
                <div className="alert alert-warning py-2">
                  {reminderPreview.recipients.skippedNoEmail > 0 && (
                    <div>{reminderPreview.recipients.skippedNoEmail} user(s) skipped - no email address on file.</div>
                  )}
                  {reminderPreview.recipients.teamsWithNoActiveMembers > 0 && (
                    <div>{reminderPreview.recipients.teamsWithNoActiveMembers} team(s) have outstanding items but no active members to notify.</div>
                  )}
                </div>
              )}

              <div className="reminder-preview-table-wrap">
                <table className="table table-sm reminder-preview-table">
                  <thead>
                    <tr>
                      <th>Recipient</th>
                      <th>Team</th>
                      <th className="text-center">Sheets</th>
                      <th className="text-center">Patching</th>
                      <th className="text-center">Controls</th>
                    </tr>
                  </thead>
                  <tbody>
                    {(reminderPreview.preview || []).map(r => (
                      <tr key={r.userId}>
                        <td>
                          <div>{r.username}</div>
                          <div className="text-muted small">{r.email}</div>
                        </td>
                        <td>{r.teamName || '-'}</td>
                        <td className="text-center">{r.counts.sheetOverdue || '-'}</td>
                        <td className="text-center">{r.counts.patchingOverdue || '-'}</td>
                        <td className="text-center">{r.counts.compensatoryIncomplete || '-'}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </>
          )}
        </Modal>
      )}

    </div>
  );
};

export default EnhancedAdminDashboard;
