import React, { useState, useEffect, useMemo } from 'react';
import { toast } from 'react-toastify';
import customAdvisoryService from '../../services/customAdvisoryService';
import Pagination from '../common/Pagination';
import EmptyState from '../common/EmptyState';
import Modal from '../common/Modal';
import './CustomAdvisoryUpload.css';

const PAGE_SIZE = 8;

const ATTACHMENT_TABS = [
  { key: 'all', label: 'All' },
  { key: 'file', label: 'File' },
  { key: 'link', label: 'Link' },
  { key: 'none', label: 'None' }
];

const getAttachmentKind = (advisory) => (advisory.file_path ? 'file' : advisory.url ? 'link' : 'none');

const CustomAdvisoryUpload = () => {
  const [title, setTitle] = useState('');
  const [execSummary, setExecSummary] = useState('');
  const [url, setUrl] = useState('');
  const [affectedProducts, setAffectedProducts] = useState('');
  const [file, setFile] = useState(null);
  const [uploading, setUploading] = useState(false);
  const [advisories, setAdvisories] = useState([]);
  const [loading, setLoading] = useState(false);
  const [editingId, setEditingId] = useState(null);
  const [editingFileName, setEditingFileName] = useState(null);
  const [showComposer, setShowComposer] = useState(false);
  const [searchTerm, setSearchTerm] = useState('');
  const [attachmentFilter, setAttachmentFilter] = useState('all');
  const [currentPage, setCurrentPage] = useState(1);

  useEffect(() => {
    fetchAdvisories();
  }, []);

  useEffect(() => {
    setCurrentPage(1);
  }, [searchTerm, attachmentFilter]);

  const fetchAdvisories = async () => {
    setLoading(true);
    try {
      const data = await customAdvisoryService.getAllAdvisories();
      setAdvisories(data);
    } catch (error) {
      console.error('Failed to fetch advisories', error);
      toast.error('Failed to load advisories');
    } finally {
      setLoading(false);
    }
  };

  const boardStats = useMemo(() => {
    if (advisories.length === 0) return null;
    const totalViews = advisories.reduce((sum, a) => sum + (a.view_count || 0), 0);
    const totalDownloads = advisories.reduce((sum, a) => sum + (a.download_count || 0), 0);
    const mostViewed = [...advisories].sort((a, b) => (b.view_count || 0) - (a.view_count || 0))[0];
    return { total: advisories.length, totalViews, totalDownloads, mostViewed };
  }, [advisories]);

  const attachmentCounts = useMemo(() => ({
    all: advisories.length,
    file: advisories.filter(a => getAttachmentKind(a) === 'file').length,
    link: advisories.filter(a => getAttachmentKind(a) === 'link').length,
    none: advisories.filter(a => getAttachmentKind(a) === 'none').length
  }), [advisories]);

  const filteredAdvisories = useMemo(() => {
    let result = [...advisories];

    if (attachmentFilter !== 'all') {
      result = result.filter(a => getAttachmentKind(a) === attachmentFilter);
    }

    const term = searchTerm.trim().toLowerCase();
    if (term) {
      result = result.filter(
        (adv) =>
          adv.title.toLowerCase().includes(term) ||
          (adv.affected_products && adv.affected_products.toLowerCase().includes(term))
      );
    }

    return result;
  }, [advisories, searchTerm, attachmentFilter]);

  const totalPages = Math.max(1, Math.ceil(filteredAdvisories.length / PAGE_SIZE));
  const pageStart = (currentPage - 1) * PAGE_SIZE;
  const pageItems = filteredAdvisories.slice(pageStart, pageStart + PAGE_SIZE);

  const handleSubmit = async (e) => {
    e.preventDefault();
    if (!title || !execSummary) {
      toast.error('Title and Executive Summary are required');
      return;
    }

    const formData = new FormData();
    formData.append('title', title);
    formData.append('exec_summary', execSummary);
    if (url) formData.append('url', url);
    if (affectedProducts) formData.append('affected_products', affectedProducts);
    if (file) formData.append('file', file);

    setUploading(true);
    try {
      if (editingId) {
        await customAdvisoryService.updateAdvisory(editingId, formData);
        toast.success('Custom advisory updated successfully!');
      } else {
        await customAdvisoryService.uploadAdvisory(formData);
        toast.success('Custom advisory uploaded successfully!');
      }

      handleCancelEdit();
      fetchAdvisories();
    } catch (error) {
      console.error('Upload failed', error);
      toast.error(error.response?.data?.error || 'Failed to upload advisory');
    } finally {
      setUploading(false);
    }
  };

  const openNewComposer = () => {
    handleCancelEdit();
    setShowComposer(true);
  };

  const handleEdit = (advisory) => {
    setEditingId(advisory.id);
    setTitle(advisory.title);
    setExecSummary(advisory.exec_summary);
    setUrl(advisory.url || '');
    setAffectedProducts(advisory.affected_products || '');
    setFile(null); // Clear file input - a new choice here replaces the existing attachment
    setEditingFileName(advisory.file_path ? advisory.file_path.split(/[/\\]/).pop().replace(/^\d+_/, '') : null);
    setShowComposer(true);
  };

  const handleCancelEdit = () => {
    setEditingId(null);
    setEditingFileName(null);
    setTitle('');
    setExecSummary('');
    setUrl('');
    setAffectedProducts('');
    setFile(null);
  };

  const closeComposer = () => {
    setShowComposer(false);
    handleCancelEdit();
  };

  const handleAccess = (advisory) => {
    customAdvisoryService.accessAdvisoryDocument(advisory).catch((err) => {
      console.error('Failed to access advisory document', err);
      toast.error('Failed to open the attachment or link.');
    });
  };

  const handleDelete = async (id) => {
    if (!window.confirm('Are you sure you want to delete this advisory?')) return;
    try {
      await customAdvisoryService.deleteAdvisory(id);
      toast.success('Advisory deleted successfully');
      if (editingId === id) closeComposer();
      fetchAdvisories();
    } catch (error) {
      toast.error('Failed to delete advisory');
    }
  };

  return (
    <div className="advisory-admin-page">
      <div className="advisory-admin-header">
        <div>
          <span className="advisory-admin-eyebrow"><i className="fas fa-bullhorn"></i> Content Management</span>
          <h1>Custom Advisories</h1>
          <p>Create and manage "News Bulletin" style security advisories shown on the News Board</p>
        </div>
        <button className="btn btn-primary advisory-new-btn" onClick={openNewComposer}>
          <i className="fas fa-plus me-2"></i>New Advisory
        </button>
      </div>

      {boardStats && (
        <div className="advisory-stats">
          <div className="advisory-stat">
            <span className="advisory-stat-icon tone-blue"><i className="fas fa-newspaper"></i></span>
            <div><strong>{boardStats.total}</strong><span>Total Advisories</span></div>
          </div>
          <div className="advisory-stat">
            <span className="advisory-stat-icon tone-green"><i className="fas fa-eye"></i></span>
            <div><strong>{boardStats.totalViews}</strong><span>Total Views</span></div>
          </div>
          <div className="advisory-stat">
            <span className="advisory-stat-icon tone-orange"><i className="fas fa-download"></i></span>
            <div><strong>{boardStats.totalDownloads}</strong><span>Total Downloads</span></div>
          </div>
          <div className="advisory-stat advisory-stat-wide">
            <span className="advisory-stat-icon tone-blue"><i className="fas fa-fire"></i></span>
            <div>
              <strong className="advisory-stat-title" title={boardStats.mostViewed.title}>
                {boardStats.mostViewed.title}
              </strong>
              <span>Most Viewed &middot; {boardStats.mostViewed.view_count || 0} views</span>
            </div>
          </div>
        </div>
      )}

      <div className="advisory-toolbar">
        <div className="advisory-tabs" role="tablist">
          {ATTACHMENT_TABS.map(tab => (
            <button
              key={tab.key}
              role="tab"
              aria-selected={attachmentFilter === tab.key}
              className={`advisory-tab ${attachmentFilter === tab.key ? 'active' : ''}`}
              onClick={() => setAttachmentFilter(tab.key)}
            >
              {tab.label} <span className="advisory-tab-count">{attachmentCounts[tab.key]}</span>
            </button>
          ))}
        </div>

        <div className="advisory-search">
          <i className="fas fa-search"></i>
          <input
            type="text"
            placeholder="Search advisories..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
          />
        </div>
      </div>

      <div className="advisory-table-panel">
        {loading ? (
          <div className="advisory-skeleton-list">
            {[1, 2, 3, 4].map(i => <div key={i} className="advisory-skeleton-row" />)}
          </div>
        ) : filteredAdvisories.length === 0 ? (
          <EmptyState
            icon="fas fa-bullhorn"
            title="No custom advisories"
            message={searchTerm || attachmentFilter !== 'all' ? 'No advisories match your filters.' : 'Use the New Advisory button to publish your first advisory.'}
          />
        ) : (
          <>
            <div className="table-responsive">
              <table className="advisory-table">
                <thead>
                  <tr>
                    <th>Advisory</th>
                    <th>Date</th>
                    <th>Attachment</th>
                    <th>Engagement</th>
                    <th className="text-end">Actions</th>
                  </tr>
                </thead>
                <tbody>
                  {pageItems.map((advisory) => (
                    <tr key={advisory.id} className={editingId === advisory.id ? 'editing-row' : ''}>
                      <td>
                        <strong>{advisory.title}</strong>
                        {advisory.affected_products && (
                          <div className="text-muted small">{advisory.affected_products}</div>
                        )}
                      </td>
                      <td className="text-nowrap text-muted small">
                        {new Date(advisory.created_at).toLocaleDateString(undefined, { month: 'short', day: 'numeric', year: 'numeric' })}
                      </td>
                      <td>
                        {advisory.file_path || advisory.url ? (
                          <button
                            type="button"
                            className="advisory-attachment-btn"
                            onClick={() => handleAccess(advisory)}
                            title={advisory.file_path ? 'Download attached file' : 'Open reference link'}
                          >
                            <i className={advisory.file_path ? 'fas fa-file-download' : 'fas fa-external-link-alt'}></i>
                            {advisory.file_path ? 'File' : 'Link'}
                          </button>
                        ) : (
                          <span className="text-muted small">None</span>
                        )}
                      </td>
                      <td>
                        <div className="advisory-engagement">
                          <span title="Views"><i className="fas fa-eye"></i> {advisory.view_count || 0}</span>
                          <span title="Downloads / reference clicks"><i className="fas fa-download"></i> {advisory.download_count || 0}</span>
                        </div>
                      </td>
                      <td className="text-end text-nowrap">
                        <button
                          className="advisory-icon-btn"
                          onClick={() => handleEdit(advisory)}
                          title="Edit"
                        >
                          <i className="fas fa-edit"></i>
                        </button>
                        <button
                          className="advisory-icon-btn advisory-icon-btn-danger"
                          onClick={() => handleDelete(advisory.id)}
                          title="Delete"
                        >
                          <i className="fas fa-trash"></i>
                        </button>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
            <div className="advisory-table-footer">
              <p className="results-summary text-muted mb-0">
                Showing {pageStart + 1}&ndash;{Math.min(pageStart + PAGE_SIZE, filteredAdvisories.length)} of{' '}
                {filteredAdvisories.length}
              </p>
              <Pagination currentPage={currentPage} totalPages={totalPages} onPageChange={setCurrentPage} />
            </div>
          </>
        )}
      </div>

      {showComposer && (
        <Modal
          title={editingId ? 'Edit Advisory' : 'New Advisory'}
          subtitle={editingId ? 'Submitting will update this advisory, not create a new one.' : 'Publish a security bulletin to the News Board.'}
          onClose={closeComposer}
          size="lg"
          footer={(
            <>
              <button type="button" className="btn btn-secondary" onClick={closeComposer}>
                Cancel
              </button>
              <button
                type="submit"
                form="advisory-composer-form"
                className="btn btn-primary"
                disabled={uploading}
              >
                {uploading ? (
                  <>
                    <span className="spinner-border spinner-border-sm me-2" role="status"></span>
                    {editingId ? 'Updating...' : 'Uploading...'}
                  </>
                ) : (
                  <>
                    <i className={editingId ? 'fas fa-save me-2' : 'fas fa-upload me-2'}></i>
                    {editingId ? 'Update Advisory' : 'Publish Advisory'}
                  </>
                )}
              </button>
            </>
          )}
        >
          <form id="advisory-composer-form" onSubmit={handleSubmit}>
            <div className="mb-3">
              <label htmlFor="title" className="form-label">Title *</label>
              <input
                type="text"
                className="form-control"
                id="title"
                value={title}
                onChange={(e) => setTitle(e.target.value)}
                required
              />
            </div>

            <div className="mb-3">
              <label htmlFor="execSummary" className="form-label">Executive Summary *</label>
              <textarea
                className="form-control"
                id="execSummary"
                rows="4"
                value={execSummary}
                onChange={(e) => setExecSummary(e.target.value)}
                required
              ></textarea>
            </div>

            <div className="row mb-3">
              <div className="col-md-6">
                <label htmlFor="url" className="form-label">URL (Optional)</label>
                <input
                  type="url"
                  className="form-control"
                  id="url"
                  value={url}
                  onChange={(e) => setUrl(e.target.value)}
                  placeholder="https://..."
                />
              </div>
              <div className="col-md-6">
                <label htmlFor="affectedProducts" className="form-label">Affected Products (Optional)</label>
                <input
                  type="text"
                  className="form-control"
                  id="affectedProducts"
                  value={affectedProducts}
                  onChange={(e) => setAffectedProducts(e.target.value)}
                />
              </div>
            </div>

            <div className="mb-1">
              <label htmlFor="advisoryFile" className="form-label">File Upload (Optional)</label>
              <input
                type="file"
                className="form-control"
                id="advisoryFile"
                onChange={(e) => setFile(e.target.files[0])}
              />
              {editingFileName ? (
                <small className="text-muted mt-1 d-block">
                  <i className="fas fa-paperclip me-1"></i>
                  Current attachment: <strong>{editingFileName}</strong>. Choose a new file to replace it, or leave this empty to keep it as-is.
                </small>
              ) : (
                <small className="text-muted mt-1 d-block">
                  Attach a PDF, image, or document related to this advisory.
                </small>
              )}
            </div>
          </form>
        </Modal>
      )}
    </div>
  );
};

export default CustomAdvisoryUpload;
