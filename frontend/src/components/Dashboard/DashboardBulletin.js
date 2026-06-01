import React, { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import customAdvisoryService from '../../services/customAdvisoryService';
import './DashboardBulletin.css';

const DashboardBulletin = () => {
  const [advisories, setAdvisories] = useState([]);
  const [loading, setLoading] = useState(true);
  const navigate = useNavigate();

  useEffect(() => {
    fetchLatestAdvisories();
  }, []);

  const fetchLatestAdvisories = async () => {
    try {
      const data = await customAdvisoryService.getAllAdvisories();
      // Only take top 3
      setAdvisories(data.slice(0, 3));
    } catch (error) {
      console.error('Failed to load bulletins', error);
    } finally {
      setLoading(false);
    }
  };

  const truncateText = (text, maxLength) => {
    if (!text) return '';
    if (text.length <= maxLength) return text;
    return text.substring(0, maxLength) + '...';
  };

  const handleReadMore = async (id) => {
    try {
      await customAdvisoryService.trackView(id);
    } catch (e) {
      console.error('Failed to track view', e);
    }
    navigate(`/news-board/${id}`);
  };

  return (
    <div className="card h-100 bulletin-widget">
      <div className="card-header d-flex justify-content-between align-items-center">
        <h5 className="mb-0">
          <i className="fas fa-bullhorn me-2 text-primary"></i>
          Latest Security Bulletins
        </h5>
        <button 
          className="btn btn-sm btn-outline-primary"
          onClick={() => navigate('/news-board')}
        >
          View All
        </button>
      </div>
      <div className="card-body p-0">
        {loading ? (
          <div className="p-4 text-center">
            <div className="spinner-border spinner-border-sm text-primary" role="status"></div>
          </div>
        ) : advisories.length === 0 ? (
          <div className="p-4 text-center text-muted">
            <p className="mb-0">No active bulletins at this time.</p>
          </div>
        ) : (
          <div className="list-group list-group-flush">
            {advisories.map(advisory => (
              <button 
                key={advisory.id}
                className="list-group-item list-group-item-action p-3 bulletin-item"
                onClick={() => handleReadMore(advisory.id)}
              >
                <div className="d-flex w-100 justify-content-between mb-1">
                  <h6 className="mb-1 fw-bold text-truncate me-2">{advisory.title}</h6>
                  <small className="text-muted text-nowrap">
                    {new Date(advisory.created_at).toLocaleDateString()}
                  </small>
                </div>
                <p className="mb-2 text-muted small" style={{
                  display: '-webkit-box',
                  WebkitLineClamp: 2,
                  WebkitBoxOrient: 'vertical',
                  overflow: 'hidden'
                }}>
                  {advisory.exec_summary}
                </p>
                {advisory.affected_products && (
                  <span className="badge bg-secondary opacity-75">
                    {truncateText(advisory.affected_products, 30)}
                  </span>
                )}
              </button>
            ))}
          </div>
        )}
      </div>
    </div>
  );
};

export default DashboardBulletin;
