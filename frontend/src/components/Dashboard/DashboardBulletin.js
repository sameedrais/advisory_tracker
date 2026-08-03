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

  const handleReadMore = (id) => {
    // The view itself is tracked by AdvisoryDetails on mount - tracking it
    // again here as well would double-count every click-through.
    navigate(`/news-board/${id}`);
  };

  return (
    <div className="bulletin-feed-panel">
      <div className="team-panel-header">
        <h3>
          <i className="fas fa-bullhorn me-2"></i>
          Security Bulletins
        </h3>
        <button className="team-panel-link" onClick={() => navigate('/news-board')}>
          View all <i className="fas fa-arrow-right ms-1"></i>
        </button>
      </div>

      <div className="bulletin-feed-body">
        {loading ? (
          <div className="p-4 text-center">
            <div className="spinner-border spinner-border-sm text-primary" role="status"></div>
          </div>
        ) : advisories.length === 0 ? (
          <div className="bulletin-feed-empty">
            <i className="fas fa-check-circle"></i>
            <p>No active bulletins at this time.</p>
          </div>
        ) : (
          <div className="bulletin-feed-timeline">
            {advisories.map(advisory => (
              <button
                key={advisory.id}
                className="bulletin-feed-item"
                onClick={() => handleReadMore(advisory.id)}
              >
                <span className="bulletin-feed-dot"></span>
                <div className="bulletin-feed-content">
                  <div className="bulletin-feed-top">
                    <h6>{advisory.title}</h6>
                    <time>{new Date(advisory.created_at).toLocaleDateString(undefined, { month: 'short', day: 'numeric' })}</time>
                  </div>
                  <p>{truncateText(advisory.exec_summary, 110)}</p>
                  {advisory.affected_products && (
                    <span className="bulletin-feed-tag">{truncateText(advisory.affected_products, 30)}</span>
                  )}
                </div>
              </button>
            ))}
          </div>
        )}
      </div>
    </div>
  );
};

export default DashboardBulletin;
