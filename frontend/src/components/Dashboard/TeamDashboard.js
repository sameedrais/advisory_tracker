import React, { useState, useEffect, useMemo } from 'react';
import { Link } from 'react-router-dom';
import sheetService from '../../services/sheetService';
import DashboardBulletin from './DashboardBulletin';
import './TeamDashboard.css';

const STATUS_META = {
  completed: { label: 'Completed', tone: 'completed', icon: 'fa-check-circle' },
  in_progress: { label: 'In Progress', tone: 'in_progress', icon: 'fa-spinner' },
  assigned: { label: 'Pending', tone: 'pending', icon: 'fa-hourglass-half' }
};

const TABS = [
  { key: 'all', label: 'All' },
  { key: 'assigned', label: 'Pending' },
  { key: 'in_progress', label: 'In Progress' },
  { key: 'completed', label: 'Completed' }
];

const getGreeting = () => {
  const hour = new Date().getHours();
  if (hour < 12) return 'Good morning';
  if (hour < 18) return 'Good afternoon';
  return 'Good evening';
};

const formatDate = (value) => {
  if (!value) return null;
  return new Date(value).toLocaleDateString(undefined, { month: 'short', day: 'numeric', year: 'numeric' });
};

// Sheet titles are consistently generated as "... - {Year}-{MonthName}"
// (see SheetUpload) - reading the month/year from there instead of
// `month_year` avoids a UTC-vs-local-timezone off-by-one-month display bug,
// since month_year is stored as a UTC midnight-ish timestamp for whichever
// timezone uploaded it.
const parseSheetMonthYear = (sheet) => {
  const match = sheet.title && sheet.title.match(/(\d{4})-(\w+)/);
  if (match) {
    return { year: match[1], month: match[2].slice(0, 3) };
  }
  if (sheet.month_year) {
    const d = new Date(sheet.month_year);
    return { year: String(d.getFullYear()), month: d.toLocaleDateString(undefined, { month: 'short' }) };
  }
  return { year: '', month: '—' };
};

const TeamDashboard = ({ user }) => {
  const [teamSheets, setTeamSheets] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [activeTab, setActiveTab] = useState('all');

  useEffect(() => {
    loadTeamData();
  }, []);

  const loadTeamData = async () => {
    try {
      setLoading(true);
      const sheets = await sheetService.getMyTeamSheets();
      setTeamSheets(sheets);
    } catch (err) {
      setError(err.message || 'Failed to load team data');
    } finally {
      setLoading(false);
    }
  };

  // team_sheets.status is only ever 'assigned', 'in_progress' or 'completed'
  // (never 'pending') - the 'assigned' key below is what the tabs/counts
  // filter on; it's just labeled "Pending" for the team member reading it.
  const stats = useMemo(() => {
    const completed = teamSheets.filter(s => s.assignment_status === 'completed').length;
    const inProgress = teamSheets.filter(s => s.assignment_status === 'in_progress').length;
    const pending = teamSheets.filter(s => s.assignment_status === 'assigned').length;
    return { totalAssigned: teamSheets.length, completed, inProgress, pending };
  }, [teamSheets]);

  const completionPct = stats.totalAssigned > 0
    ? Math.round((stats.completed / stats.totalAssigned) * 100)
    : 0;

  const summaryLine = useMemo(() => {
    if (stats.totalAssigned === 0) return "You don't have any sheets assigned yet.";
    if (stats.pending > 0) return `You have ${stats.pending} sheet${stats.pending === 1 ? '' : 's'} waiting to be started.`;
    if (stats.inProgress > 0) return `You have ${stats.inProgress} sheet${stats.inProgress === 1 ? '' : 's'} in progress.`;
    return "You're all caught up — nice work!";
  }, [stats]);

  const visibleSheets = useMemo(() => {
    const sorted = [...teamSheets].sort((a, b) => new Date(b.assigned_at) - new Date(a.assigned_at));
    if (activeTab === 'all') return sorted;
    return sorted.filter(s => s.assignment_status === activeTab);
  }, [teamSheets, activeTab]);

  const firstName = user?.first_name || user?.username || user?.email?.split('@')[0] || 'there';

  if (loading) {
    return (
      <div className="team-dashboard">
        <div className="team-skeleton-hero" />
        <div className="team-skeleton-rail" />
        <div className="team-main-grid">
          <div className="team-skeleton-panel" />
          <div className="team-skeleton-side">
            <div className="team-skeleton-panel" />
            <div className="team-skeleton-panel team-skeleton-panel-sm" />
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="team-dashboard">
      {error && (
        <div className="alert alert-danger mb-4">
          <i className="fas fa-exclamation-triangle me-2"></i>
          {error}
        </div>
      )}

      {/* Hero */}
      <section className="team-hero">
        <div className="team-hero-main">
          <span className="team-hero-eyebrow">
            <i className="fas fa-users"></i> Team Dashboard
          </span>
          <h1 className="team-hero-title">{getGreeting()}, {firstName}</h1>
          <p className="team-hero-subtitle">{summaryLine}</p>

          <div className="team-hero-progress">
            <div className="team-hero-progress-track">
              <div className="team-hero-progress-fill" style={{ width: `${completionPct}%` }}></div>
            </div>
            <span className="team-hero-progress-label">
              {completionPct}% complete &middot; {stats.completed}/{stats.totalAssigned} sheets
            </span>
          </div>
        </div>

        <div className="team-hero-actions">
          <Link to="/my-sheets" className="btn btn-primary btn-lg">
            <i className="fas fa-clipboard-list me-2"></i>My Sheets
          </Link>
          <Link to="/news-board" className="btn btn-outline-secondary">
            <i className="fas fa-newspaper me-2"></i>News Board
          </Link>
        </div>
      </section>

      {/* Stat rail */}
      <div className="team-stat-rail">
        <div className="team-stat">
          <span className="team-stat-icon tone-neutral"><i className="fas fa-clipboard-list"></i></span>
          <div className="team-stat-body">
            <strong>{stats.totalAssigned}</strong>
            <span>Total Assigned</span>
          </div>
        </div>
        <div className="team-stat">
          <span className="team-stat-icon tone-completed"><i className="fas fa-check-circle"></i></span>
          <div className="team-stat-body">
            <strong>{stats.completed}</strong>
            <span>Completed</span>
          </div>
        </div>
        <div className="team-stat">
          <span className="team-stat-icon tone-in_progress"><i className="fas fa-spinner"></i></span>
          <div className="team-stat-body">
            <strong>{stats.inProgress}</strong>
            <span>In Progress</span>
          </div>
        </div>
        <div className="team-stat">
          <span className="team-stat-icon tone-pending"><i className="fas fa-hourglass-half"></i></span>
          <div className="team-stat-body">
            <strong>{stats.pending}</strong>
            <span>Pending</span>
          </div>
        </div>
      </div>

      {/* Main grid */}
      <div className="team-main-grid">
        <div className="team-sheets-panel">
          <div className="team-panel-header">
            <h2>Your Sheets</h2>
            <Link to="/my-sheets" className="team-panel-link">
              View all <i className="fas fa-arrow-right ms-1"></i>
            </Link>
          </div>

          <div className="team-tabs" role="tablist">
            {TABS.map(tab => {
              const count = tab.key === 'all' ? stats.totalAssigned
                : tab.key === 'assigned' ? stats.pending
                : tab.key === 'in_progress' ? stats.inProgress
                : stats.completed;
              return (
                <button
                  key={tab.key}
                  role="tab"
                  aria-selected={activeTab === tab.key}
                  className={`team-tab ${activeTab === tab.key ? 'active' : ''}`}
                  onClick={() => setActiveTab(tab.key)}
                >
                  {tab.label} <span className="team-tab-count">{count}</span>
                </button>
              );
            })}
          </div>

          <div className="team-sheets-list">
            {visibleSheets.length > 0 ? (
              visibleSheets.map((sheet) => {
                const meta = STATUS_META[sheet.assignment_status] || STATUS_META.assigned;
                const { month, year } = parseSheetMonthYear(sheet);
                return (
                  <div key={sheet.id} className={`team-sheet-row tone-${meta.tone}`}>
                    <div className="team-sheet-month">
                      <span className="team-sheet-month-label">{month}</span>
                      <span className="team-sheet-year">{year}</span>
                    </div>

                    <div className="team-sheet-main">
                      <h5>{sheet.title || 'Untitled Sheet'}</h5>
                      <div className="team-sheet-meta">
                        <span><i className="fas fa-calendar-plus"></i> Assigned {formatDate(sheet.assigned_at)}</span>
                        {sheet.started_at && (
                          <span><i className="fas fa-play"></i> Started {formatDate(sheet.started_at)}</span>
                        )}
                        {sheet.completed_at && (
                          <span><i className="fas fa-flag-checkered"></i> Completed {formatDate(sheet.completed_at)}</span>
                        )}
                      </div>
                    </div>

                    <span className={`team-status-pill tone-${meta.tone}`}>
                      <i className={`fas ${meta.icon}`}></i> {meta.label}
                    </span>

                    <Link to={`/team-sheets/${sheet.id}/edit`} className="btn btn-sm btn-primary team-sheet-action">
                      {sheet.assignment_status === 'completed' ? 'View' : 'Work On'}
                    </Link>
                  </div>
                );
              })
            ) : (
              <div className="team-empty-state">
                <i className="fas fa-inbox"></i>
                <p>
                  {stats.totalAssigned === 0
                    ? 'No sheets assigned to your team yet'
                    : `No ${TABS.find(t => t.key === activeTab)?.label.toLowerCase()} sheets right now`}
                </p>
              </div>
            )}
          </div>
        </div>

        <aside className="team-side-rail">
          <DashboardBulletin />

          <div className="quick-links-panel">
            <h3>Quick Links</h3>
            <nav className="quick-links-list">
              <Link to="/my-sheets" className="quick-link-item">
                <span className="quick-link-icon"><i className="fas fa-clipboard-list"></i></span>
                <span className="quick-link-text">
                  My Sheets
                  <small>View and update assigned sheets</small>
                </span>
                <i className="fas fa-chevron-right quick-link-chevron"></i>
              </Link>
              <Link to="/news-board" className="quick-link-item">
                <span className="quick-link-icon"><i className="fas fa-newspaper"></i></span>
                <span className="quick-link-text">
                  News Board
                  <small>Latest advisories &amp; bulletins</small>
                </span>
                <i className="fas fa-chevron-right quick-link-chevron"></i>
              </Link>
            </nav>
          </div>
        </aside>
      </div>
    </div>
  );
};

export default TeamDashboard;
