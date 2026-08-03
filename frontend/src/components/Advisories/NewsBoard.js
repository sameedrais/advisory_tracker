import React, { useState, useEffect, useMemo } from 'react';
import { useNavigate } from 'react-router-dom';
import customAdvisoryService from '../../services/customAdvisoryService';
import authService from '../../services/authService';
import Pagination from '../common/Pagination';
import EmptyState from '../common/EmptyState';
import './NewsBoard.css';

const PAGE_SIZE = 9;
const ACCENTS = ['accent-blue', 'accent-green', 'accent-orange'];

const formatDate = (value) =>
  new Date(value).toLocaleDateString('en-US', { year: 'numeric', month: 'short', day: 'numeric' });

const formatRelative = (value) => {
  const diffMs = Date.now() - new Date(value).getTime();
  const days = Math.floor(diffMs / (1000 * 60 * 60 * 24));
  if (days <= 0) return 'Today';
  if (days === 1) return 'Yesterday';
  if (days < 7) return `${days}d ago`;
  if (days < 30) return `${Math.floor(days / 7)}w ago`;
  return null;
};

const isRecent = (value) => (Date.now() - new Date(value).getTime()) < 3 * 24 * 60 * 60 * 1000;

const NewsBoard = () => {
  const [advisories, setAdvisories] = useState([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');
  const [sortBy, setSortBy] = useState('newest'); // newest, oldest, most_clicked
  const [currentPage, setCurrentPage] = useState(1);
  const navigate = useNavigate();
  const currentUser = authService.getCurrentUser();
  const isAdmin = currentUser && currentUser.role === 'admin';

  useEffect(() => {
    fetchAdvisories();
  }, []);

  // Any change to the result set (new search, new sort) should land the
  // user back on page 1 - otherwise a narrower search can leave them
  // stranded on a page number that no longer exists.
  useEffect(() => {
    setCurrentPage(1);
  }, [searchTerm, sortBy]);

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

  const boardStats = useMemo(() => {
    if (advisories.length === 0) return null;
    const totalViews = advisories.reduce((sum, a) => sum + (a.view_count || 0), 0);
    const totalDownloads = advisories.reduce((sum, a) => sum + (a.download_count || 0), 0);
    const mostViewed = [...advisories].sort((a, b) => (b.view_count || 0) - (a.view_count || 0))[0];
    return { total: advisories.length, totalViews, totalDownloads, mostViewed };
  }, [advisories]);

  const filteredAndSorted = useMemo(() => {
    let result = [...advisories];

    if (searchTerm) {
      const term = searchTerm.toLowerCase();
      result = result.filter(
        (adv) =>
          adv.title.toLowerCase().includes(term) ||
          (adv.affected_products && adv.affected_products.toLowerCase().includes(term)) ||
          (adv.exec_summary && adv.exec_summary.toLowerCase().includes(term))
      );
    }

    result.sort((a, b) => {
      if (sortBy === 'newest') return new Date(b.created_at) - new Date(a.created_at);
      if (sortBy === 'oldest') return new Date(a.created_at) - new Date(b.created_at);
      if (sortBy === 'most_clicked') return (b.view_count || 0) - (a.view_count || 0);
      return 0;
    });

    return result;
  }, [advisories, searchTerm, sortBy]);

  const totalPages = Math.max(1, Math.ceil(filteredAndSorted.length / PAGE_SIZE));
  const pageStart = (currentPage - 1) * PAGE_SIZE;
  const pageItems = filteredAndSorted.slice(pageStart, pageStart + PAGE_SIZE);

  // The featured hero only makes sense on an unfiltered, newest-first,
  // first-page view - otherwise "featured" would be a confusing thing to
  // see while searching or paging through older results.
  const showHero = currentPage === 1 && !searchTerm && sortBy === 'newest' && pageItems.length > 0;
  const heroItem = showHero ? pageItems[0] : null;
  const gridItems = showHero ? pageItems.slice(1) : pageItems;

  const handleReadMore = (id) => {
    // The view itself is tracked by AdvisoryDetails on mount - tracking it
    // again here as well would double-count every click-through.
    navigate(`/news-board/${id}`);
  };

  return (
    <div className="news-board-container">
      <div className="news-board-toolbar">
        <div className="news-board-heading">
          <span className="news-board-eyebrow"><i className="fas fa-shield-alt"></i> Security Feed</span>
          <h1>News Board</h1>
          <p>Latest custom advisories and bulletins from your security team</p>
        </div>
        <div className="news-board-controls">
          <div className="search-box position-relative">
            <i className="fas fa-search position-absolute top-50 start-0 translate-middle-y ms-3 text-muted"></i>
            <input
              type="text"
              className="form-control ps-5 rounded-pill"
              placeholder="Search title, product, or summary..."
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
            />
          </div>
          <select
            className="form-select rounded-pill sort-select"
            value={sortBy}
            onChange={(e) => setSortBy(e.target.value)}
            aria-label="Sort advisories"
          >
            <option value="newest">Newest First</option>
            <option value="oldest">Oldest First</option>
            <option value="most_clicked">Most Viewed</option>
          </select>
        </div>
      </div>

      {isAdmin && boardStats && (
        <div className="news-admin-stats">
          <div className="news-admin-stat">
            <span className="news-admin-stat-icon tone-blue"><i className="fas fa-newspaper"></i></span>
            <div><strong>{boardStats.total}</strong><span>Total Advisories</span></div>
          </div>
          <div className="news-admin-stat">
            <span className="news-admin-stat-icon tone-green"><i className="fas fa-eye"></i></span>
            <div><strong>{boardStats.totalViews}</strong><span>Total Views</span></div>
          </div>
          <div className="news-admin-stat">
            <span className="news-admin-stat-icon tone-orange"><i className="fas fa-download"></i></span>
            <div><strong>{boardStats.totalDownloads}</strong><span>Total Downloads</span></div>
          </div>
          <div className="news-admin-stat news-admin-stat-wide">
            <span className="news-admin-stat-icon tone-blue"><i className="fas fa-fire"></i></span>
            <div>
              <strong className="news-admin-stat-title" title={boardStats.mostViewed.title}>
                {boardStats.mostViewed.title}
              </strong>
              <span>Most Viewed &middot; {boardStats.mostViewed.view_count || 0} views</span>
            </div>
          </div>
        </div>
      )}

      {loading ? (
        <div className="news-board-skeleton">
          <div className="news-hero-skeleton" />
          <div className="news-grid-skeleton">
            {[1, 2, 3, 4, 5, 6].map(i => <div key={i} className="news-card-skeleton" />)}
          </div>
        </div>
      ) : filteredAndSorted.length === 0 ? (
        <EmptyState
          icon="fas fa-inbox"
          title="No advisories found"
          message={searchTerm ? 'Try a different search term.' : 'Check back later for new security bulletins.'}
        />
      ) : (
        <>
          <p className="results-summary text-muted">
            Showing {pageStart + 1}&ndash;{Math.min(pageStart + PAGE_SIZE, filteredAndSorted.length)} of{' '}
            {filteredAndSorted.length} advisor{filteredAndSorted.length === 1 ? 'y' : 'ies'}
            {searchTerm && (
              <span className="news-search-chip">
                Searching &ldquo;{searchTerm}&rdquo;
                <button onClick={() => setSearchTerm('')} aria-label="Clear search"><i className="fas fa-times"></i></button>
              </span>
            )}
          </p>

          {heroItem && (
            <div className="news-hero" onClick={() => handleReadMore(heroItem.id)}>
              <div className="news-hero-body">
                <span className="news-hero-badge"><i className="fas fa-bolt"></i> Latest Advisory</span>
                <h2>{heroItem.title}</h2>
                <p>{heroItem.exec_summary}</p>
                <div className="news-hero-meta">
                  <span><i className="far fa-calendar-alt"></i> {formatDate(heroItem.created_at)}</span>
                  {heroItem.affected_products && (
                    <span><i className="fas fa-box"></i> {heroItem.affected_products}</span>
                  )}
                  {isAdmin && (
                    <span><i className="fas fa-eye"></i> {heroItem.view_count || 0} views</span>
                  )}
                </div>
                <button className="btn btn-light rounded-pill px-4 news-hero-cta">
                  Read Full Advisory <i className="fas fa-arrow-right ms-1"></i>
                </button>
              </div>
              <div className="news-hero-icon"><i className="fas fa-shield-virus"></i></div>
            </div>
          )}

          <div className="news-grid">
            {gridItems.map((advisory, idx) => {
              const relative = formatRelative(advisory.created_at);
              return (
                <div
                  className={`news-card ${ACCENTS[idx % ACCENTS.length]}`}
                  key={advisory.id}
                  onClick={() => handleReadMore(advisory.id)}
                >
                  <div className="news-card-top">
                    <h5>{advisory.title}</h5>
                    <div className="news-card-badges">
                      {isRecent(advisory.created_at) && <span className="news-new-badge">New</span>}
                      {advisory.file_path ? (
                        <span className="badge attachment-badge attachment-badge-file" title="Has a downloadable attachment">
                          <i className="fas fa-paperclip"></i>
                        </span>
                      ) : advisory.url ? (
                        <span className="badge attachment-badge attachment-badge-link" title="Links to a reference URL">
                          <i className="fas fa-link"></i>
                        </span>
                      ) : null}
                    </div>
                  </div>

                  <div className="text-muted small mb-2 news-card-date">
                    <i className="far fa-calendar-alt me-1"></i>
                    {relative || formatDate(advisory.created_at)}
                  </div>

                  {advisory.affected_products && (
                    <div className="mb-2">
                      <span className="badge affected-badge">
                        <i className="fas fa-box"></i>
                        <span>{advisory.affected_products}</span>
                      </span>
                    </div>
                  )}

                  <p className="news-card-summary">{advisory.exec_summary}</p>

                  <div className="news-card-footer">
                    {isAdmin ? (
                      <div className="text-muted small d-flex gap-3">
                        <span title="Views"><i className="fas fa-eye me-1"></i>{advisory.view_count || 0}</span>
                        <span title="Downloads / reference clicks"><i className="fas fa-download me-1"></i>{advisory.download_count || 0}</span>
                      </div>
                    ) : (
                      <span></span>
                    )}
                    <span className="news-card-link">
                      Read More <i className="fas fa-arrow-right ms-1"></i>
                    </span>
                  </div>
                </div>
              );
            })}
          </div>

          <Pagination currentPage={currentPage} totalPages={totalPages} onPageChange={setCurrentPage} />
        </>
      )}
    </div>
  );
};

export default NewsBoard;
