import React, { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import customAdvisoryService from '../../services/customAdvisoryService';
import authService from '../../services/authService';
import './NewsBoard.css';

const NewsBoard = () => {
  const [advisories, setAdvisories] = useState([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');
  const [sortBy, setSortBy] = useState('newest'); // newest, oldest, most_clicked
  const navigate = useNavigate();
  const currentUser = authService.getCurrentUser();
  const isAdmin = currentUser && currentUser.role === 'admin';

  useEffect(() => {
    fetchAdvisories();
  }, []);

  const fetchAdvisories = async () => {
    setLoading(true);
    try {
      const data = await customAdvisoryService.getAllAdvisories();
      setAdvisories(data);
    } catch (error) {
      console.error('Failed to load advisories', error);
    } finally {
      setLoading(false);
    }
  };

  const filteredAndSortedAdvisories = () => {
    let result = [...advisories];

    // Search
    if (searchTerm) {
      const term = searchTerm.toLowerCase();
      result = result.filter(
        adv =>
          adv.title.toLowerCase().includes(term) ||
          (adv.affected_products && adv.affected_products.toLowerCase().includes(term))
      );
    }

    // Sort
    result.sort((a, b) => {
      if (sortBy === 'newest') {
        return new Date(b.created_at) - new Date(a.created_at);
      } else if (sortBy === 'oldest') {
        return new Date(a.created_at) - new Date(b.created_at);
      } else if (sortBy === 'most_clicked') {
        return (b.view_count || 0) - (a.view_count || 0);
      }
      return 0;
    });

    return result;
  };

  const handleReadMore = async (id) => {
    try {
      // Don't await if we want it to be snappy, but await is fine since it's light
      await customAdvisoryService.trackView(id);
    } catch (e) {
      console.error('Failed to track view', e);
    }
    navigate(`/news-board/${id}`);
  };

  const displayList = filteredAndSortedAdvisories();

  return (
    <div className="container-fluid p-4 news-board-container">
      <div className="row mb-4 align-items-center">
        <div className="col-md-6">
          <h2 className="mb-0">
            <i className="fas fa-newspaper me-2 text-primary"></i>
            Security News Board
          </h2>
          <p className="text-muted mb-0 mt-1">Latest custom advisories and bulletins</p>
        </div>
        <div className="col-md-6 mt-3 mt-md-0 d-flex gap-3 justify-content-md-end">
          <div className="search-box position-relative flex-grow-1" style={{ maxWidth: '300px' }}>
            <i className="fas fa-search position-absolute top-50 translate-middle-y ms-3 text-muted"></i>
            <input
              type="text"
              className="form-control ps-5 rounded-pill"
              placeholder="Search advisories..."
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
            />
          </div>
          <select 
            className="form-select rounded-pill w-auto"
            value={sortBy}
            onChange={(e) => setSortBy(e.target.value)}
          >
            <option value="newest">Newest First</option>
            <option value="oldest">Oldest First</option>
            <option value="most_clicked">Most Clicked</option>
          </select>
        </div>
      </div>

      {loading ? (
        <div className="text-center py-5">
          <div className="spinner-border text-primary" role="status"></div>
          <p className="mt-2 text-muted">Loading latest news...</p>
        </div>
      ) : displayList.length === 0 ? (
        <div className="card shadow-sm border-0 py-5 text-center">
          <div className="card-body">
            <i className="fas fa-inbox fa-3x text-muted mb-3"></i>
            <h4>No advisories found</h4>
            <p className="text-muted">Try adjusting your search criteria.</p>
          </div>
        </div>
      ) : (
        <div className="row g-4">
          {displayList.map(advisory => (
            <div className="col-12 col-xl-6" key={advisory.id}>
              <div className="card h-100 advisory-card">
                <div className="card-body d-flex flex-column">
                  <div className="d-flex justify-content-between align-items-start mb-2">
                    <h5 className="card-title fw-bold mb-0 me-3">{advisory.title}</h5>
                    <span className="badge bg-light text-dark border rounded-pill px-3 py-2">
                      <i className="far fa-calendar-alt me-1"></i>
                      {new Date(advisory.created_at).toLocaleDateString()}
                    </span>
                  </div>
                  
                  {advisory.affected_products && (
                    <div className="mb-3">
                      <span className="badge bg-secondary opacity-75">
                        <i className="fas fa-box me-1"></i>
                        {advisory.affected_products}
                      </span>
                    </div>
                  )}

                  <p className="card-text text-muted flex-grow-1" style={{
                    display: '-webkit-box',
                    WebkitLineClamp: 3,
                    WebkitBoxOrient: 'vertical',
                    overflow: 'hidden'
                  }}>
                    {advisory.exec_summary}
                  </p>

                  <div className="d-flex justify-content-between align-items-center mt-3 pt-3 border-top">
                    {isAdmin ? (
                      <div className="text-muted small">
                        <span className="me-3">
                          <i className="fas fa-eye me-1"></i>
                          {advisory.view_count || 0}
                        </span>
                        <span>
                          <i className="fas fa-download me-1"></i>
                          {advisory.download_count || 0}
                        </span>
                      </div>
                    ) : (
                      <div></div>
                    )}
                    <button 
                      className="btn btn-outline-primary rounded-pill px-4"
                      onClick={() => handleReadMore(advisory.id)}
                    >
                      Read More <i className="fas fa-arrow-right ms-1"></i>
                    </button>
                  </div>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
};

export default NewsBoard;
