import React, { useState, useEffect, useMemo } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import sheetService from '../../services/sheetService';
import EmptyState from '../common/EmptyState';
import './TeamSheets.css';

const TABS = [
  { key: 'all', label: 'All' },
  { key: 'assigned', label: 'Assigned' },
  { key: 'in_progress', label: 'In Progress' },
  { key: 'completed', label: 'Completed' }
];

const STATUS_META = {
  assigned: { label: 'Assigned', tone: 'assigned', icon: 'fa-hourglass-half' },
  in_progress: { label: 'In Progress', tone: 'in_progress', icon: 'fa-spinner' },
  completed: { label: 'Completed', tone: 'completed', icon: 'fa-check-circle' }
};

// Sheet titles are consistently generated as "... - {Year}-{MonthName}" (see
// SheetUpload) - parsing the month/year from there avoids a UTC-vs-local
// timezone off-by-one-month bug in the raw `month_year` timestamp.
const parseSheetMonthYear = (sheet) => {
  const match = sheet.title && sheet.title.match(/(\d{4})-(\w+)/);
  if (match) return { year: match[1], month: match[2].slice(0, 3) };
  if (sheet.month_year) {
    const d = new Date(sheet.month_year);
    return { year: String(d.getFullYear()), month: d.toLocaleDateString(undefined, { month: 'short' }) };
  }
  return { year: '', month: '—' };
};

const formatDate = (value) => {
  if (!value) return null;
  return new Date(value).toLocaleDateString(undefined, { month: 'short', day: 'numeric', year: 'numeric' });
};

const TeamSheets = ({ user }) => {
  const navigate = useNavigate();
  const [sheets, setSheets] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [activeTab, setActiveTab] = useState('all');
  const [searchTerm, setSearchTerm] = useState('');
  const [sortOrder, setSortOrder] = useState('newest');

  useEffect(() => {
    loadTeamSheets();
  }, []);

  const loadTeamSheets = async () => {
    try {
      setLoading(true);
      setError('');
      const data = await sheetService.getMyTeamSheets();
      setSheets(data || []);
    } catch (err) {
      console.error('Failed to load team sheets:', err);
      setError(err.message || 'Failed to load team sheets');
    } finally {
      setLoading(false);
    }
  };

  const handleStartSheet = async (sheetId) => {
    try {
      await sheetService.startTeamSheet(sheetId);
      await loadTeamSheets();
    } catch (err) {
      setError(err.message || 'Failed to start sheet');
    }
  };

  const handleUpdateStatusComments = (sheetId) => {
    navigate(`/team-sheets/${sheetId}/edit`);
  };

  const counts = useMemo(() => ({
    all: sheets.length,
    assigned: sheets.filter(s => s.assignment_status === 'assigned').length,
    in_progress: sheets.filter(s => s.assignment_status === 'in_progress').length,
    completed: sheets.filter(s => s.assignment_status === 'completed').length
  }), [sheets]);

  const visibleSheets = useMemo(() => {
    let result = [...sheets];

    if (activeTab !== 'all') {
      result = result.filter(s => s.assignment_status === activeTab);
    }

    if (searchTerm.trim()) {
      const term = searchTerm.trim().toLowerCase();
      result = result.filter(s => (s.title || '').toLowerCase().includes(term));
    }

    result.sort((a, b) => {
      const diff = new Date(b.assigned_at) - new Date(a.assigned_at);
      return sortOrder === 'newest' ? diff : -diff;
    });

    return result;
  }, [sheets, activeTab, searchTerm, sortOrder]);

  if (loading) {
    return (
      <div className="my-sheets-page">
        <div className="my-sheets-skeleton-header" />
        <div className="my-sheets-skeleton-toolbar" />
        <div className="my-sheets-skeleton-list">
          {[1, 2, 3, 4].map(i => <div key={i} className="my-sheets-skeleton-row" />)}
        </div>
      </div>
    );
  }

  return (
    <div className="my-sheets-page">
      <div className="my-sheets-header">
        <div>
          <span className="my-sheets-eyebrow"><i className="fas fa-clipboard-list"></i> Workspace</span>
          <h1>My Sheets</h1>
          <p>Sheets assigned to {user?.team_id ? 'your team' : 'you'} — review, work on, and track progress.</p>
        </div>
      </div>

      {error && (
        <div className="alert alert-danger alert-dismissible fade show" role="alert">
          {error}
          <button type="button" className="btn-close" onClick={() => setError('')}></button>
        </div>
      )}

      <div className="my-sheets-toolbar">
        <div className="my-sheets-tabs" role="tablist">
          {TABS.map(tab => (
            <button
              key={tab.key}
              role="tab"
              aria-selected={activeTab === tab.key}
              className={`my-sheets-tab ${activeTab === tab.key ? 'active' : ''}`}
              onClick={() => setActiveTab(tab.key)}
            >
              {tab.label} <span className="my-sheets-tab-count">{counts[tab.key]}</span>
            </button>
          ))}
        </div>

        <div className="my-sheets-filters">
          <div className="my-sheets-search">
            <i className="fas fa-search"></i>
            <input
              type="text"
              placeholder="Search sheets..."
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
            />
          </div>
          <select
            className="my-sheets-sort"
            value={sortOrder}
            onChange={(e) => setSortOrder(e.target.value)}
            aria-label="Sort sheets"
          >
            <option value="newest">Newest First</option>
            <option value="oldest">Oldest First</option>
          </select>
        </div>
      </div>

      {visibleSheets.length === 0 ? (
        <EmptyState
          icon="fas fa-file-excel"
          title="No sheets found"
          message={
            sheets.length === 0
              ? 'No sheets have been assigned to your team yet.'
              : searchTerm
                ? 'Try a different search term.'
                : `No ${TABS.find(t => t.key === activeTab)?.label.toLowerCase()} sheets right now.`
          }
        />
      ) : (
        <div className="my-sheets-list">
          {visibleSheets.map((sheet) => {
            const meta = STATUS_META[sheet.assignment_status] || STATUS_META.assigned;
            const { month, year } = parseSheetMonthYear(sheet);
            return (
              <div key={sheet.id} className={`my-sheet-row tone-${meta.tone}`}>
                <div className="my-sheet-month">
                  <span className="my-sheet-month-label">{month}</span>
                  <span className="my-sheet-year">{year}</span>
                </div>

                <div className="my-sheet-main">
                  <h5>{sheet.title || 'Untitled Sheet'}</h5>
                  <div className="my-sheet-meta">
                    {sheet.file_name && (
                      <span className="my-sheet-file" title={sheet.file_name}>
                        <i className="fas fa-file-excel"></i> {sheet.file_name}
                      </span>
                    )}
                    <span><i className="fas fa-calendar-plus"></i> Assigned {formatDate(sheet.assigned_at)}</span>
                    {sheet.started_at && (
                      <span><i className="fas fa-play"></i> Started {formatDate(sheet.started_at)}</span>
                    )}
                    {sheet.completed_at && (
                      <span><i className="fas fa-flag-checkered"></i> Completed {formatDate(sheet.completed_at)}</span>
                    )}
                  </div>
                </div>

                <span className={`my-sheet-status-pill tone-${meta.tone}`}>
                  <i className={`fas ${meta.icon}`}></i> {meta.label}
                </span>

                <div className="my-sheet-actions">
                  {(sheet.assignment_status === 'assigned' || sheet.assignment_status === 'in_progress') && (
                    <Link to={`/team-sheets/${sheet.id}/edit`} className="btn btn-primary btn-sm">
                      <i className="fas fa-edit me-1"></i>Select &amp; Edit
                    </Link>
                  )}

                  {sheet.assignment_status === 'assigned' && (
                    <button className="btn btn-success btn-sm" onClick={() => handleStartSheet(sheet.id)}>
                      <i className="fas fa-play me-1"></i>Start
                    </button>
                  )}

                  {sheet.assignment_status === 'completed' && (
                    <>
                      <Link to={`/team-sheets/${sheet.id}/edit`} className="btn btn-outline-success btn-sm">
                        <i className="fas fa-eye me-1"></i>View Responses
                      </Link>
                      <button
                        className="btn btn-outline-warning btn-sm"
                        onClick={() => handleUpdateStatusComments(sheet.id)}
                        title="Update status, comments, and implementation date (works even after submission)"
                      >
                        <i className="fas fa-edit me-1"></i>Update
                      </button>
                    </>
                  )}
                </div>
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
};

export default TeamSheets;
