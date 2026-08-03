import React, { useState, useEffect, useRef } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import { toast } from 'react-toastify';
import customAdvisoryService from '../../services/customAdvisoryService';
import authService from '../../services/authService';
import LoadingSpinner from '../common/LoadingSpinner';
import EmptyState from '../common/EmptyState';
import './AdvisoryDetails.css';

const AdvisoryDetails = () => {
  const { id } = useParams();
  const navigate = useNavigate();
  const [advisory, setAdvisory] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  const currentUser = authService.getCurrentUser();
  const isAdmin = currentUser && currentUser.role === 'admin';

  // Guards the view-tracking call against React 18 StrictMode's dev-only
  // double effect invocation (mount -> cleanup -> mount again, on purpose,
  // to surface exactly this kind of non-idempotent side effect). The ref
  // survives that synthetic re-run, so trackView still fires exactly once
  // per real navigation to a given id, in both dev and production.
  const trackedViewIdRef = useRef(null);

  useEffect(() => {
    fetchAdvisory();

    // A "view" is defined by this page actually being displayed, so it's
    // tracked here rather than at the list page's "Read More" click - a
    // direct link, bookmark, or refresh lands here without ever going
    // through that button, and previously wasn't counted at all.
    if (trackedViewIdRef.current !== id) {
      trackedViewIdRef.current = id;
      customAdvisoryService.trackView(id).catch((err) => {
        console.error('Failed to track view', err);
      });
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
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
    if (!advisory) return;

    // window.open (for url-only advisories) happens synchronously inside
    // accessAdvisoryDocument, in the same tick as this click, so popup
    // blockers treat it as a direct result of the user gesture.
    customAdvisoryService
      .accessAdvisoryDocument(advisory)
      .then(() => {
        setAdvisory((prev) => (prev ? { ...prev, download_count: (prev.download_count || 0) + 1 } : prev));
      })
      .catch((err) => {
        console.error(err);
        toast.error('Failed to access the document or link.');
      });
  };

  if (loading) {
    return (
      <div className="container p-5 mt-5">
        <LoadingSpinner label="Loading advisory details..." size="lg" />
      </div>
    );
  }

  if (error || !advisory) {
    return (
      <div className="container p-5 mt-5">
        <EmptyState icon="fas fa-exclamation-triangle" title="Advisory Not Found" message={error}>
          <button className="btn btn-primary mt-3" onClick={() => navigate('/news-board')}>
            Return to News Board
          </button>
        </EmptyState>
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
            <div className="card-header border-0 bg-transparent pt-5 pb-4 px-3 px-md-5">
              <div className="d-flex align-items-center flex-wrap gap-2 mb-3">
                <span className="badge bg-primary rounded-pill px-3 py-2 fs-6">
                  <i className="fas fa-shield-alt me-2"></i>
                  Security Advisory
                </span>
                {advisory.file_path ? (
                  <span className="badge attachment-type-badge attachment-type-file">
                    <i className="fas fa-paperclip me-1"></i> File Attachment
                  </span>
                ) : advisory.url ? (
                  <span className="badge attachment-type-badge attachment-type-link">
                    <i className="fas fa-link me-1"></i> External Reference
                  </span>
                ) : null}
                <span className="text-muted">
                  <i className="far fa-calendar-alt me-2"></i>
                  {new Date(advisory.created_at).toLocaleDateString('en-US', {
                    year: 'numeric', month: 'long', day: 'numeric', hour: '2-digit', minute: '2-digit'
                  })}
                </span>
              </div>
              <h1 className="fw-bolder display-6 mb-0">{advisory.title}</h1>
            </div>

            <div className="card-body px-3 px-md-5 py-4">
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

            <div className="card-footer border-0 bg-transparent px-3 px-md-5 pb-5 pt-0 text-center">
              {(advisory.file_path || advisory.url) ? (
                <>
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
                  {advisory.url && !advisory.file_path && (
                    <p className="reference-url-hint text-muted small mt-3 mb-0">
                      Opens in a new tab: <span className="reference-url-value">{advisory.url}</span>
                    </p>
                  )}
                </>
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
