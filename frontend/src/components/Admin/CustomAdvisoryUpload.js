import React, { useState, useEffect } from 'react';
import { toast } from 'react-toastify';
import customAdvisoryService from '../../services/customAdvisoryService';
import authService from '../../services/authService';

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

  useEffect(() => {
    fetchAdvisories();
  }, []);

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
      
      // Reset form
      setEditingId(null);
      setTitle('');
      setExecSummary('');
      setUrl('');
      setAffectedProducts('');
      setFile(null);
      const fileInput = document.getElementById('advisoryFile');
      if (fileInput) fileInput.value = '';
      
      fetchAdvisories();
    } catch (error) {
      console.error('Upload failed', error);
      toast.error(error.response?.data?.error || 'Failed to upload advisory');
    } finally {
      setUploading(false);
    }
  };

  const handleEdit = (advisory) => {
    setEditingId(advisory.id);
    setTitle(advisory.title);
    setExecSummary(advisory.exec_summary);
    setUrl(advisory.url || '');
    setAffectedProducts(advisory.affected_products || '');
    setFile(null); // Clear file input
    const fileInput = document.getElementById('advisoryFile');
    if (fileInput) fileInput.value = '';
    
    // Scroll to top
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const handleCancelEdit = () => {
    setEditingId(null);
    setTitle('');
    setExecSummary('');
    setUrl('');
    setAffectedProducts('');
    setFile(null);
    const fileInput = document.getElementById('advisoryFile');
    if (fileInput) fileInput.value = '';
  };

  const handleDelete = async (id) => {
    if (!window.confirm('Are you sure you want to delete this advisory?')) return;
    try {
      await customAdvisoryService.deleteAdvisory(id);
      toast.success('Advisory deleted successfully');
      fetchAdvisories();
    } catch (error) {
      toast.error('Failed to delete advisory');
    }
  };

  return (
    <div className="container-fluid p-4">
      <div className="row">
        <div className="col-lg-8 offset-lg-2">
          <div className="d-flex justify-content-between align-items-center mb-4">
            <div>
              <h1 className="h3 mb-0">Custom Advisory Upload</h1>
              <p className="text-muted">Create "News Bulletin" style advisories</p>
            </div>
          </div>

          <div className="card mb-4">
            <div className="card-body">
              <form onSubmit={handleSubmit}>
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

                <div className="mb-4">
                  <label htmlFor="advisoryFile" className="form-label">File Upload (Optional)</label>
                  <input
                    type="file"
                    className="form-control"
                    id="advisoryFile"
                    onChange={(e) => setFile(e.target.files[0])}
                  />
                  <small className="text-muted mt-1 d-block">
                    Attach a PDF, image, or document related to this advisory.
                  </small>
                </div>

                <div className="d-grid gap-2 d-md-flex justify-content-md-end">
                  {editingId && (
                    <button type="button" className="btn btn-secondary me-md-2" onClick={handleCancelEdit}>
                      Cancel Edit
                    </button>
                  )}
                  <button
                    type="submit"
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
                        <i className={editingId ? "fas fa-save me-2" : "fas fa-upload me-2"}></i>
                        {editingId ? 'Update Custom Advisory' : 'Upload Custom Advisory'}
                      </>
                    )}
                  </button>
                </div>
              </form>
            </div>
          </div>

          <div className="card mt-4">
            <div className="card-header">
              <h5 className="mb-0">
                <i className="fas fa-list me-2"></i>
                Uploaded Custom Advisories
              </h5>
            </div>
            <div className="card-body">
              {loading ? (
                <div className="text-center">
                  <div className="spinner-border spinner-border-sm" role="status"></div>
                </div>
              ) : advisories.length === 0 ? (
                <p className="text-muted mb-0">No custom advisories found.</p>
              ) : (
                <div className="table-responsive">
                  <table className="table table-hover">
                    <thead>
                      <tr>
                        <th>Title</th>
                        <th>Date</th>
                        <th>Views</th>
                        <th>Downloads</th>
                        <th>Actions</th>
                      </tr>
                    </thead>
                    <tbody>
                      {advisories.map((advisory) => (
                        <tr key={advisory.id}>
                          <td><strong>{advisory.title}</strong></td>
                          <td>{new Date(advisory.created_at).toLocaleDateString()}</td>
                          <td>
                            <span className="badge bg-info text-dark rounded-pill">
                              <i className="fas fa-eye me-1"></i> {advisory.view_count || 0}
                            </span>
                          </td>
                          <td>
                            <span className="badge bg-success rounded-pill">
                              <i className="fas fa-download me-1"></i> {advisory.download_count || 0}
                            </span>
                          </td>
                          <td>
                            <button
                              className="btn btn-warning btn-sm me-2"
                              onClick={() => handleEdit(advisory)}
                            >
                              <i className="fas fa-edit"></i>
                            </button>
                            <button
                              className="btn btn-danger btn-sm"
                              onClick={() => handleDelete(advisory.id)}
                            >
                              <i className="fas fa-trash"></i>
                            </button>
                          </td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              )}
            </div>
          </div>

        </div>
      </div>
    </div>
  );
};

export default CustomAdvisoryUpload;
