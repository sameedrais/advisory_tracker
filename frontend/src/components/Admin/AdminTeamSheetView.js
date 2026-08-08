import React, { useState, useEffect, useRef, useCallback } from 'react';
import { useParams, useNavigate, useLocation } from 'react-router-dom';
import sheetService from '../../services/sheetService';
import NotificationPanel from '../common/NotificationPanel';
import { formatDate } from '../../utils/helpers';
import '../common/PageHeader.css';
import './AdminTeamSheetView.css';

const AdminTeamSheetView = () => {
  const { sheetId, teamKey } = useParams();
  const navigate = useNavigate();
  const location = useLocation();
  const [teamData, setTeamData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [isAutoRefresh, setIsAutoRefresh] = useState(true);
  const [lastUpdated, setLastUpdated] = useState(null);
  const [refreshing, setRefreshing] = useState(false);
  // Never actually wired to a live connection (sseService was unused dead
  // code and has been removed) - the indicator this feeds always reads
  // "Disconnected". Left as static state rather than removed outright since
  // the render below still displays it.
  const [sseConnected] = useState(false);
  const [unlocking, setUnlocking] = useState(false);
  const [highlightedEntryId, setHighlightedEntryId] = useState(null);
  const hasLoadedRef = useRef(false);

  // Filter states
  const [filters, setFilters] = useState({
    riskLevel: '',
    deployedInKE: '',
    vendorContacted: '',
    searchTerm: ''
  });
  const [filteredResponses, setFilteredResponses] = useState([]);

  // Handle URL parameters for entry highlighting
  useEffect(() => {
    const searchParams = new URLSearchParams(location.search);
    const highlightEntryId = searchParams.get('highlight_entry');
    if (highlightEntryId) {
      setHighlightedEntryId(parseInt(highlightEntryId));
      // Scroll to the highlighted entry after a short delay to ensure data is loaded
      setTimeout(() => {
        const element = document.getElementById(`entry-${highlightEntryId}`);
        if (element) {
          element.scrollIntoView({ behavior: 'smooth', block: 'center' });
        }
      }, 1000);
    }
  }, [location.search]);

  const loadTeamSheetData = useCallback(async (showLoading = true) => {
    try {
      if (showLoading) {
        setRefreshing(true);
        setLoading(true);
      }
        setError('');
      
      console.log('🔄 Loading team sheet data for:', { sheetId, teamKey });
      const data = await sheetService.getAdminTeamSheetData(sheetId, teamKey);
      console.log('✅ Team sheet data received:', data);
      console.log('📊 Assignment status:', data.assignment_status);
      console.log('📊 Assignment object:', data.assignment);
      console.log('📊 Team name:', data.team_name);
      console.log('📊 Responses count:', data.responses?.length);
      console.log('📊 First response sample:', data.responses?.[0]);
      
      setTeamData(data);
      setLastUpdated(new Date());
      hasLoadedRef.current = true;
    } catch (err) {
      console.error('❌ Error loading team sheet data:', err);
      setError(err.message || 'Failed to load team sheet data');
    } finally {
      if (showLoading) {
        setRefreshing(false);
        setLoading(false);
      }
    }
  }, [sheetId, teamKey]);

  useEffect(() => {
    console.log('🔄 AdminTeamSheetView useEffect triggered:', { sheetId, teamKey });
    // Reset the loaded flag when sheetId or teamKey changes
    hasLoadedRef.current = false;
    if (sheetId && teamKey) {
    loadTeamSheetData();
    }
  }, [sheetId, teamKey, loadTeamSheetData]);

  // Auto-refresh functionality
  useEffect(() => {
    let interval;
    if (isAutoRefresh) {
      interval = setInterval(() => {
        loadTeamSheetData(false); // Use silent refresh
      }, 30000); // Refresh every 30 seconds
    }
    return () => {
      if (interval) clearInterval(interval);
    };
  }, [isAutoRefresh, loadTeamSheetData]);

  // Check for recent updates and highlight them
  const isRecentlyUpdated = (updatedAt) => {
    if (!updatedAt) return false;
    const updateTime = new Date(updatedAt);
    const now = new Date();
    const diffInMinutes = (now - updateTime) / (1000 * 60);
    return diffInMinutes < 5; // Highlight updates from last 5 minutes
  };

  const formatTimeAgo = (date) => {
    if (!date) return '';
    const now = new Date();
    const diff = now - date;
    const minutes = Math.floor(diff / (1000 * 60));
    const hours = Math.floor(diff / (1000 * 60 * 60));
    
    if (minutes < 1) return 'just now';
    if (minutes < 60) return `${minutes}m ago`;
    if (hours < 24) return `${hours}h ago`;
    return date.toLocaleDateString();
  };


  // Filter responses based on current filters
  const applyFilters = useCallback(() => {
    if (!teamData?.responses) {
      setFilteredResponses([]);
      return;
    }

    let filtered = [...teamData.responses];

    // Filter by risk level
    if (filters.riskLevel) {
      filtered = filtered.filter(response => {
        const riskLevel = response.risk_level || response.original_risk_level;
        return riskLevel === filters.riskLevel;
      });
    }

    // Filter by deployed in KE
    if (filters.deployedInKE) {
      filtered = filtered.filter(response => response.deployed_in_ke === filters.deployedInKE);
    }

    // Filter by vendor contacted
    if (filters.vendorContacted) {
      filtered = filtered.filter(response => response.vendor_contacted === filters.vendorContacted);
    }

    // Filter by search term
    if (filters.searchTerm) {
      const searchLower = filters.searchTerm.toLowerCase();
      filtered = filtered.filter(response => 
        (response.product_name && response.product_name.toLowerCase().includes(searchLower)) ||
        (response.vendor_name && response.vendor_name.toLowerCase().includes(searchLower)) ||
        (response.oem_vendor && response.oem_vendor.toLowerCase().includes(searchLower)) ||
        (response.cve && response.cve.toLowerCase().includes(searchLower)) ||
        (Array.isArray(response.sites) && response.sites.some(s => s.toLowerCase().includes(searchLower))) ||
        (response.comments && response.comments.toLowerCase().includes(searchLower))
      );
    }

    setFilteredResponses(filtered);
  }, [teamData?.responses, filters]);

  // Apply filters when data or filters change
  useEffect(() => {
    applyFilters();
  }, [applyFilters]);

  // Handle filter changes
  const handleFilterChange = (filterType, value) => {
    setFilters(prev => ({
      ...prev,
      [filterType]: value
    }));
  };

  // Clear all filters
  const clearFilters = () => {
    setFilters({
      riskLevel: '',
      deployedInKE: '',
      vendorContacted: '',
      searchTerm: ''
    });
  };

  const handleUnlockSheet = async () => {
    if (!window.confirm(`Are you sure you want to unlock this sheet for ${teamData.team_name || teamData.teamName}? This will reset the sheet status from completed back to in-progress, allowing the team to continue working on it.`)) {
      return;
    }

    setUnlocking(true);
    try {
      const reason = prompt('Please provide a reason for unlocking this sheet (optional):') || 'Admin decision';
      
      // Get team ID from the assignment data
      const teamId = teamData.assignment?.team_id || teamData.team_id;
      if (!teamId) {
        throw new Error('Team ID not found');
      }
      
      await sheetService.unlockTeamSheet(sheetId, teamId, reason);
      
      // Refresh the data to show updated status
      await loadTeamSheetData();
      
      alert('Sheet unlocked successfully! The team can now continue working on it.');
    } catch (error) {
      console.error('Failed to unlock sheet:', error);
      alert('Failed to unlock sheet: ' + (error.message || 'Unknown error'));
    } finally {
      setUnlocking(false);
    }
  };

  const getEntryStatusColor = (response) => {
    if (!response.current_status) return 'table-light';
    
    const hasKeyFields = response.vendor_contacted && 
                        ((response.deployed_in_ke === 'Y' && response.compensatory_controls_provided) || 
                         response.deployed_in_ke === 'N');
    
    if (hasKeyFields) return 'table-success';
    if (response.current_status) return 'table-warning';
    return 'table-light';
  };

  // Translates getEntryStatusColor's Bootstrap contextual class into a
  // theme-aware row class - table-success/table-warning render as fixed
  // pastel backgrounds that don't adapt to dark theme.
  const getRowStateClass = (response) => {
    const color = getEntryStatusColor(response);
    if (color === 'table-success') return 'row-complete';
    if (color === 'table-warning') return 'row-in-progress';
    return '';
  };

  const getRiskClass = (level) => (level ? level.toLowerCase() : 'unknown');

  // Yes/No/N-A chip helper, used so Vendor Contacted and Compensatory
  // Controls read the same way as the Deployed column instead of raw text.
  const ynChipClass = (value) => (value === 'Y' ? 'yes' : value === 'N' ? 'no' : 'na');
  const ynChipLabel = (value) => (value === 'Y' ? 'Yes' : value === 'N' ? 'No' : 'N/A');

  // Client-side summary tiles for this team's responses, mirroring the
  // stat cards on the All Entries page.
  const computeStats = () => {
    const responses = teamData?.responses || [];
    // A product that isn't deployed in KE has nothing to patch - the form
    // auto-locks its status to 'N/A' (see TeamSheetEditor's
    // handleResponseChange), so it can never reach current_status
    // 'Completed' on its own and used to sit outside every stat bucket
    // forever. Deployed='No' rows are therefore always done; only
    // Deployed='Yes' rows need their status checked.
    return {
      deployed: responses.filter((r) => r.deployed_in_ke === 'Y').length,
      notDeployed: responses.filter((r) => r.deployed_in_ke === 'N').length,
      completed: responses.filter((r) => r.deployed_in_ke === 'N' || r.current_status === 'Completed').length,
      inProgress: responses.filter((r) => r.current_status === 'In Progress').length,
      pending: responses.filter((r) => !r.current_status || r.current_status === 'New' || r.current_status === 'Not Started').length
    };
  };

  if (loading) {
    return (
      <div className="container-fluid p-4">
        <div className="d-flex justify-content-center align-items-center" style={{ minHeight: '400px' }}>
          <div className="spinner-border text-primary" role="status">
            <span className="visually-hidden">Loading...</span>
          </div>
        </div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="container-fluid p-4">
        <div className="alert alert-danger">
          {error}
        </div>
      </div>
    );
  }

  if (!teamData) {
    return (
      <div className="container-fluid p-4">
        <div className="alert alert-warning">
          No team sheet data found.
        </div>
      </div>
    );
  }

  const stats = computeStats();

  return (
    <div className="container-fluid p-4 admin-team-sheet-page">
      <div className="row">
        <div className="col-12">
          <div className="page-header">
            <div>
              <h1 className="page-header-title mb-0">
                <i className="fas fa-broadcast-tower page-header-icon"></i>
                {teamData.team_name || teamData.teamName} Team - Live Sheet View
                {refreshing && (
                  <span className="ms-2">
                    <div className="spinner-border spinner-border-sm text-primary" role="status">
                      <span className="visually-hidden">Refreshing...</span>
                    </div>
                  </span>
                )}
              </h1>
              <p className="page-header-subtitle">
                {teamData.sheet?.title}
                {lastUpdated && (
                  <span className="ms-2 small">
                    • Last updated: {formatTimeAgo(lastUpdated)}
                  </span>
                )}
                <span className="ms-2 small">
                  • Real-time: 
                  <span className={`ms-1 ${sseConnected ? 'text-success' : 'text-warning'}`}>
                    <i className={`fas ${sseConnected ? 'fa-wifi' : 'fa-wifi-slash'} me-1`}></i>
                    {sseConnected ? 'Connected' : 'Disconnected'}
                  </span>
                </span>
              </p>
            </div>
            <div className="d-flex gap-2 align-items-center">
              <NotificationPanel />
              <button 
                className="btn btn-outline-secondary" 
                onClick={() => navigate('/admin/team-sheets')}
              >
                <i className="fas fa-arrow-left me-1"></i>
                Back to Sheets
              </button>
              
              {/* Show unlock button only if sheet is completed */}
              {teamData.assignment?.status === 'completed' && (
                <button 
                  className="btn btn-warning" 
                  onClick={handleUnlockSheet}
                  disabled={unlocking}
                  title="Unlock sheet to allow team to continue working"
                >
                  {unlocking ? (
                    <>
                      <span className="spinner-border spinner-border-sm me-1" role="status"></span>
                      Unlocking...
                    </>
                  ) : (
                    <>
                      <i className="fas fa-unlock me-1"></i>
                      Unlock Sheet
                    </>
                  )}
                </button>
              )}
              
              <button 
                className="btn btn-outline-primary" 
                onClick={() => loadTeamSheetData()}
                disabled={refreshing}
              >
                <i className="fas fa-sync-alt me-1"></i>
                {refreshing ? 'Refreshing...' : 'Refresh'}
              </button>
              
              <button 
                className={`btn ${isAutoRefresh ? 'btn-success' : 'btn-outline-success'}`}
                onClick={() => setIsAutoRefresh(!isAutoRefresh)}
              >
                <i className="fas fa-eye me-1"></i>
                {isAutoRefresh ? 'Auto-refresh ON' : 'Auto-refresh OFF'}
              </button>
            </div>
          </div>

          {/* Sheet Information */}
          <div className="info-cards-row">
            <div className="info-card">
              <h3 className="info-card-title"><i className="fas fa-file-lines"></i>Sheet Information</h3>
              <div className="info-row">
                <span className="info-row-label">Title</span>
                <span className="info-row-value">{teamData.sheet?.title}</span>
              </div>
              <div className="info-row">
                <span className="info-row-label">Status</span>
                <span className="info-row-value">{teamData.sheet?.status}</span>
              </div>
              <div className="info-row">
                <span className="info-row-label">Created</span>
                <span className="info-row-value">{teamData.sheet?.created_at ? formatDate(teamData.sheet.created_at) : 'N/A'}</span>
              </div>
            </div>

            <div className="info-card">
              <h3 className="info-card-title"><i className="fas fa-chart-line"></i>Team Progress & Status</h3>
              <div className="info-row">
                <span className="info-row-label">Assignment Status</span>
                <span className="info-row-value">
                  <span className={`assignment-status-chip status-${teamData.assignment_status || 'unknown'}`}>
                    {teamData.assignment_status?.replace('_', ' ') || 'Unknown'}
                  </span>
                </span>
              </div>
              {teamData.assignment_status === 'completed' && (
                <div className="info-row">
                  <span className="info-row-label">Locked</span>
                  <button
                    className="btn btn-outline-warning btn-sm"
                    onClick={handleUnlockSheet}
                    disabled={unlocking}
                    title="Unlock this sheet to allow the team to edit their responses again"
                  >
                    {unlocking ? (
                      <>
                        <span className="spinner-border spinner-border-sm me-1" role="status"></span>
                        Unlocking...
                      </>
                    ) : (
                      <>
                        <i className="fas fa-unlock me-1"></i>
                        Unlock Sheet
                      </>
                    )}
                  </button>
                </div>
              )}
              <div className="info-row">
                <span className="info-row-label">Total Responses</span>
                <span className="info-row-value">{teamData.responses?.length || 0}</span>
              </div>
              <div className="info-row">
                <span className="info-row-label">Assigned At</span>
                <span className="info-row-value">{teamData.assigned_at ? formatDate(teamData.assigned_at) : 'N/A'}</span>
              </div>
              <div className="info-row">
                <span className="info-row-label">Submitted At</span>
                <span className="info-row-value">{teamData.submitted_at ? formatDate(teamData.submitted_at) : 'Not submitted'}</span>
              </div>
            </div>
          </div>

          {/* Summary tiles */}
          <div className="stats-grid">
            <div className="stat-card">
              <div className="stat-icon deployed"><i className="fas fa-check"></i></div>
              <div><h3>{stats.deployed}</h3><p>Deployed in KE</p></div>
            </div>
            <div className="stat-card">
              <div className="stat-icon not-deployed"><i className="fas fa-xmark"></i></div>
              <div><h3>{stats.notDeployed}</h3><p>Not Deployed</p></div>
            </div>
            <div className="stat-card">
              <div className="stat-icon completed"><i className="fas fa-flag"></i></div>
              <div><h3>{stats.completed}</h3><p>Completed</p></div>
            </div>
            <div className="stat-card">
              <div className="stat-icon in-progress"><i className="fas fa-clock"></i></div>
              <div><h3>{stats.inProgress}</h3><p>In Progress</p></div>
            </div>
            <div className="stat-card">
              <div className="stat-icon pending"><i className="fas fa-hourglass-half"></i></div>
              <div><h3>{stats.pending}</h3><p>Pending</p></div>
            </div>
          </div>

          {/* Team Responses */}
          <div className="responses-panel">
            <div className="responses-panel-header">
              <h3 className="responses-panel-title">
                <i className="fas fa-table-list"></i>
                Live Team Responses
                <span className="entries-panel-count">
                  {filters.searchTerm || filters.riskLevel || filters.deployedInKE || filters.vendorContacted
                    ? `${filteredResponses.length} of ${teamData.responses?.length || 0}`
                    : `${teamData.responses?.length || 0}`}
                </span>
              </h3>
              <div className="d-flex align-items-center gap-2">
                <span className="live-indicator">
                  <span className={`live-dot ${isAutoRefresh ? '' : 'paused'}`}></span>
                  {isAutoRefresh ? 'Auto-updating every 30s' : 'Auto-update paused'}
                </span>
                {refreshing && <div className="spinner-border spinner-border-sm" role="status"></div>}
              </div>
            </div>

            {teamData.responses && teamData.responses.length > 0 ? (
              <>
                {/* Filters */}
                <div className="filters-bar">
                  <div className="filter-field">
                    <label>Search</label>
                    <input
                      type="text"
                      placeholder="Search products, vendors, CVE..."
                      value={filters.searchTerm}
                      onChange={(e) => handleFilterChange('searchTerm', e.target.value)}
                    />
                  </div>
                  <div className="filter-field">
                    <label>Risk Level</label>
                    <select
                      value={filters.riskLevel}
                      onChange={(e) => handleFilterChange('riskLevel', e.target.value)}
                    >
                      <option value="">All Risk Levels</option>
                      <option value="Critical">Critical</option>
                      <option value="High">High</option>
                      <option value="Medium">Medium</option>
                      <option value="Low">Low</option>
                    </select>
                  </div>
                  <div className="filter-field">
                    <label>Deployed in KE</label>
                    <select
                      value={filters.deployedInKE}
                      onChange={(e) => handleFilterChange('deployedInKE', e.target.value)}
                    >
                      <option value="">All</option>
                      <option value="Y">Yes</option>
                      <option value="N">No</option>
                    </select>
                  </div>
                  <div className="filter-field">
                    <label>Vendor Contacted</label>
                    <select
                      value={filters.vendorContacted}
                      onChange={(e) => handleFilterChange('vendorContacted', e.target.value)}
                    >
                      <option value="">All</option>
                      <option value="Y">Yes</option>
                      <option value="N">No</option>
                    </select>
                  </div>
                  <div className="filters-actions">
                    <button className="btn btn-outline-secondary btn-sm" onClick={clearFilters}>
                      <i className="fas fa-times me-1"></i>
                      Clear Filters
                    </button>
                    <span className="cell-muted">
                      Showing {filteredResponses.length} of {teamData.responses.length} entries
                    </span>
                  </div>
                </div>

                <div className="responses-table-wrap">
                  <table className="responses-table">
                    <thead>
                      <tr>
                        <th>Product</th>
                        <th>Risk</th>
                        <th>CVE</th>
                        <th>Deployed</th>
                        <th>Site</th>
                        <th>Status</th>
                        <th>Vendor Contact</th>
                        <th>Patching</th>
                        <th>Compensatory Controls</th>
                        <th>Comments</th>
                        <th>Updated</th>
                      </tr>
                    </thead>
                    <tbody>
                      {filteredResponses.map((response, index) => {
                        const entryId = response.original_entry_id || response.id;
                        const riskLevel = response.risk_level || response.original_risk_level;
                        const riskClass = getRiskClass(riskLevel);
                        const recent = isRecentlyUpdated(response.updated_at);
                        const highlighted = highlightedEntryId === entryId;
                        const rowClasses = [
                          getRowStateClass(response),
                          recent ? 'row-recent' : '',
                          highlighted ? 'row-highlighted' : ''
                        ].filter(Boolean).join(' ');

                        return (
                          <tr key={response.id || index} id={`entry-${entryId}`} className={rowClasses}>
                            <td>
                              <div className="cell-primary">
                                {response.product_name || 'N/A'}
                                {recent && (
                                  <span className="updated-badge">
                                    <i className="fas fa-clock"></i>Updated
                                  </span>
                                )}
                              </div>
                              <div className="cell-muted">{response.vendor_name || response.oem_vendor || 'N/A'}</div>
                              {response.source && (
                                <a href={response.source} target="_blank" rel="noopener noreferrer" style={{ color: 'var(--accent)', fontSize: '0.78rem' }}>
                                  {response.source.includes('cisa.gov') ? 'CISA Advisory' : 'Source Link'}
                                </a>
                              )}
                            </td>
                            <td><span className={`risk-chip risk-${riskClass}`}>{riskLevel || 'N/A'}</span></td>
                            <td className="cell-muted cve-cell" title={response.cve || ''}>{response.cve || 'N/A'}</td>
                            <td>
                              <span className={`deployed-chip ${response.deployed_in_ke === 'Y' ? 'yes' : 'no'}`}>
                                {response.deployed_in_ke === 'Y' ? 'Yes' : 'No'}
                              </span>
                            </td>
                            <td className="cell-muted">
                              {response.deployed_in_ke === 'Y' && Array.isArray(response.sites) && response.sites.length > 0
                                ? response.sites.join(', ')
                                : 'N/A'}
                            </td>
                            <td>
                              {response.deployed_in_ke === 'Y' ? (
                                <span className="status-chip">{response.current_status || 'N/A'}</span>
                              ) : (
                                <span className="cell-muted">N/A</span>
                              )}
                            </td>
                            <td>
                              <span className={`deployed-chip ${ynChipClass(response.deployed_in_ke === 'Y' ? response.vendor_contacted : null)}`}>
                                {response.deployed_in_ke === 'Y' ? ynChipLabel(response.vendor_contacted) : 'N/A'}
                              </span>
                              {response.deployed_in_ke === 'Y' && response.vendor_contacted === 'Y' && response.vendor_contact_date && (
                                <div className="cell-muted mt-1">Contact: {formatDate(response.vendor_contact_date)}</div>
                              )}
                            </td>
                            <td>
                              <div className="patching-cell">
                                <span>Est: <strong>{response.deployed_in_ke === 'Y' && response.patching_est_release_date ? formatDate(response.patching_est_release_date) : 'N/A'}</strong></span>
                                <span>Impl: <strong>{response.deployed_in_ke === 'Y' && response.implementation_date ? formatDate(response.implementation_date) : 'N/A'}</strong></span>
                              </div>
                            </td>
                            <td>
                              <span className={`deployed-chip ${ynChipClass(response.deployed_in_ke === 'Y' ? response.compensatory_controls_provided : null)}`}>
                                {response.deployed_in_ke === 'Y' ? ynChipLabel(response.compensatory_controls_provided) : 'N/A'}
                              </span>
                              {response.deployed_in_ke === 'Y' && response.compensatory_controls_provided === 'Y' && response.compensatory_controls_details && (
                                <div className="cell-muted mt-1">{response.compensatory_controls_details}</div>
                              )}
                            </td>
                            <td className="comments-cell">
                              {response.comments ? (
                                <span title={response.comments}>
                                  {response.comments.length > 50 ?
                                    response.comments.substring(0, 50) + '...' :
                                    response.comments}
                                </span>
                              ) : (
                                <span className="cell-muted">No comments</span>
                              )}
                            </td>
                            <td>
                              <div className="cell-muted">{formatDate(response.updated_at) || 'N/A'}</div>
                              {recent && (
                                <div className="cell-muted" style={{ color: 'var(--accent)' }}>
                                  <i className="fas fa-arrows-rotate"></i> {formatTimeAgo(new Date(response.updated_at))}
                                </div>
                              )}
                            </td>
                          </tr>
                        );
                      })}
                    </tbody>
                  </table>
                </div>
              </>
            ) : (
              <div className="text-center py-5">
                <i className="fas fa-inbox fa-3x text-muted mb-3"></i>
                <h5>
                  {filters.searchTerm || filters.riskLevel || filters.deployedInKE || filters.vendorContacted
                    ? 'No Matching Responses'
                    : 'No Responses Yet'}
                </h5>
                <p className="text-muted">
                  {filters.searchTerm || filters.riskLevel || filters.deployedInKE || filters.vendorContacted
                    ? 'No responses match your current filters. Try adjusting your search criteria.'
                    : 'This team hasn\'t submitted any responses for this sheet.'}
                </p>
                {(filters.searchTerm || filters.riskLevel || filters.deployedInKE || filters.vendorContacted) && (
                  <button
                    className="btn btn-outline-secondary btn-sm"
                    onClick={clearFilters}
                  >
                    <i className="fas fa-times me-1"></i>
                    Clear Filters
                  </button>
                )}
              </div>
            )}
          </div>
        </div>
      </div>
    </div>
  );
};

export default AdminTeamSheetView;
