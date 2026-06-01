import React, { useState, useEffect } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import customAdvisoryService from '../../services/customAdvisoryService';
import authService from '../../services/authService';
import './AdvisoryDetails.css';

const AdvisoryDetails = () => {
  const { id } = useParams();
  const navigate = useNavigate();
  const [advisory, setAdvisory] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  
  const currentUser = authService.getCurrentUser();
  const isAdmin = currentUser && currentUser.role === 'admin';

  useEffect(() => {
    fetchAdvisory();
  }, [id]);

  const fetchAdvisory = async () => {
    try {
      const data = await customAdvisoryService.getAdvisoryById(id);
      setAdvisory(data);
    } catch (err) {
      console.error('Error fetching advisory:', err);
      setError('Failed to load the advisory. It may have been deleted.');
    } finally {
      setLoading(false);
    }
  };

  const handleAccessDocument = () => {
    // This triggers the download count on the backend and downloads/redirects
    const backendUrl = process.env.REACT_APP_API_URL || 'http://localhost:3001/api';
    const viewUrl = `${backendUrl}/custom-advisories/${id}/download`;
    
    // We get the token to append to the URL if needed, but usually downloads 
    // from an authenticated session need to handle cookies or we can just open in a new tab 
    // assuming they have an active session/cookie, or we fetch it via axios and trigger download.
    // The easiest robust way for a backend res.download or res.redirect is window.open
    
    const token = localStorage.getItem('token');
    
    // Since our backend uses requireAuth middleware, a simple window.open might fail if it relies on Bearer token headers.
    // If we use cookies, it would work. But this app seems to use Bearer tokens (authService.js).
    // Let's implement a fetch that downloads the file so we can pass the auth header.
    
    fetch(viewUrl, {
      method: 'GET',
      headers: {
        'Authorization': `Bearer ${token}`
      }
    })
    .then(async response => {
      if (!response.ok) throw new Error('Failed to access document');
      
      // If it's a redirect to a URL, fetch doesn't automatically open it in a new window how we want,
      // but wait, if it's a URL it might be returned as JSON? 
      // The backend says:
      // if (advisory.file_path) return res.download(absolutePath);
      // else if (advisory.url) return res.redirect(advisory.url);
      
      if (response.redirected) {
        window.open(response.url, '_blank');
        return;
      }

      // Check if the response is JSON (like a redirect URL returned as json or just a tracked message)
      const contentType = response.headers.get('content-type');
      if (contentType && contentType.includes('application/json')) {
        const data = await response.json();
        if (data.url) {
          window.open(data.url, '_blank');
          return;
        }
      } else {
        // It's a file download
        const blob = await response.blob();
        
        // Try to extract filename from Content-Disposition header
        const disposition = response.headers.get('Content-Disposition');
        let filename = 'advisory-document';
        if (disposition && disposition.indexOf('filename=') !== -1) {
            const filenameRegex = /filename[^;=\n]*=((['"]).*?\2|[^;\n]*)/;
            const matches = filenameRegex.exec(disposition);
            if (matches != null && matches[1]) { 
              filename = matches[1].replace(/['"]/g, '');
            }
        }
        
        const url = window.URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = filename;
        document.body.appendChild(a);
        a.click();
        window.URL.revokeObjectURL(url);
        document.body.removeChild(a);
      }
      
      // Update local download count purely for visual immediate feedback
      setAdvisory(prev => ({...prev, download_count: (prev.download_count || 0) + 1}));
      
    })
    .catch(err => {
      console.error(err);
      alert('Error accessing document.');
    });
  };

  if (loading) {
    return (
      <div className="container p-5 text-center mt-5">
        <div className="spinner-border text-primary" role="status" style={{ width: '3rem', height: '3rem' }}></div>
        <h4 className="mt-4 text-muted">Loading advisory details...</h4>
      </div>
    );
  }

  if (error || !advisory) {
    return (
      <div className="container p-5 text-center mt-5">
        <i className="fas fa-exclamation-triangle fa-4x text-warning mb-4"></i>
        <h3>Advisory Not Found</h3>
        <p className="text-muted">{error}</p>
        <button className="btn btn-primary mt-3" onClick={() => navigate('/news-board')}>
          Return to News Board
        </button>
      </div>
    );
  }

  return (
    <div className="container-fluid p-4 advisory-details-container">
      <div className="row justify-content-center">
        <div className="col-12 col-lg-10 col-xl-8">
          
          <button 
            className="btn btn-link text-decoration-none p-0 mb-4 text-muted d-flex align-items-center back-btn"
            onClick={() => navigate('/news-board')}
          >
            <i className="fas fa-arrow-left me-2"></i> Back to News Board
          </button>

          <div className="card shadow-lg border-0 details-card">
            <div className="card-header border-0 bg-transparent pt-5 pb-4 px-5">
              <div className="d-flex align-items-center mb-3">
                <span className="badge bg-primary rounded-pill px-3 py-2 me-3 fs-6">
                  <i className="fas fa-shield-alt me-2"></i>
                  Security Advisory
                </span>
                <span className="text-muted">
                  <i className="far fa-calendar-alt me-2"></i>
                  {new Date(advisory.created_at).toLocaleDateString('en-US', { 
                    year: 'numeric', month: 'long', day: 'numeric', hour: '2-digit', minute: '2-digit' 
                  })}
                </span>
              </div>
              <h1 className="fw-bolder display-5 mb-0">{advisory.title}</h1>
            </div>

            <div className="card-body px-5 py-4">
              {advisory.affected_products && (
                <div className="mb-5 p-4 rounded-3 affected-products-box">
                  <h6 className="text-uppercase fw-bold text-muted mb-2">
                    <i className="fas fa-box-open me-2"></i> Affected Products
                  </h6>
                  <p className="mb-0 fs-5">{advisory.affected_products}</p>
                </div>
              )}

              <div className="mb-5">
                <h4 className="fw-bold mb-4 border-bottom pb-2">Executive Summary</h4>
                <div className="exec-summary-content fs-5 text-muted lh-lg" style={{ whiteSpace: 'pre-line' }}>
                  {advisory.exec_summary}
                </div>
              </div>

              {isAdmin && (
                <div className="text-muted small mb-4 d-flex align-items-center">
                  <span className="me-3">
                    <i className="fas fa-eye me-2"></i>
                    {advisory.view_count || 0} Views
                  </span>
                  <span>
                    <i className="fas fa-download me-2"></i>
                    {advisory.download_count || 0} Downloads
                  </span>
                </div>
              )}
            </div>

            <div className="card-footer border-0 bg-transparent px-5 pb-5 pt-0 text-center">
              {(advisory.file_path || advisory.url) ? (
                <button 
                  className="btn btn-primary btn-lg rounded-pill px-5 py-3 shadow action-btn"
                  onClick={handleAccessDocument}
                >
                  {advisory.file_path ? (
                    <><i className="fas fa-file-download me-2"></i> Download Security Document</>
                  ) : (
                    <><i className="fas fa-external-link-alt me-2"></i> Visit Reference URL</>
                  )}
                </button>
              ) : (
                <div className="alert alert-secondary mb-0 rounded-pill">
                  <i className="fas fa-info-circle me-2"></i>
                  No attachments or reference links are associated with this advisory.
                </div>
              )}
            </div>
          </div>

        </div>
      </div>
    </div>
  );
};

export default AdvisoryDetails;
