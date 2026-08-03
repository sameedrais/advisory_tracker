import React from 'react';
import './Pagination.css';

// Builds a compact page-number list with '...' gaps, e.g. 1 ... 4 5 [6] 7 8 ... 20
const buildPageList = (current, total) => {
  const pages = [];
  const windowSize = 1;
  const add = (p) => pages.push(p);

  add(1);
  if (current - windowSize > 2) add('ellipsis-start');

  for (let p = Math.max(2, current - windowSize); p <= Math.min(total - 1, current + windowSize); p++) {
    add(p);
  }

  if (current + windowSize < total - 1) add('ellipsis-end');
  if (total > 1) add(total);

  return pages;
};

const Pagination = ({ currentPage, totalPages, onPageChange }) => {
  if (totalPages <= 1) return null;

  const pages = buildPageList(currentPage, totalPages);

  return (
    <nav className="app-pagination" aria-label="Pagination">
      <button
        type="button"
        className="page-btn nav-btn"
        onClick={() => onPageChange(currentPage - 1)}
        disabled={currentPage === 1}
        aria-label="Previous page"
      >
        <i className="fas fa-chevron-left"></i>
      </button>

      {pages.map((p, idx) =>
        typeof p === 'number' ? (
          <button
            key={p}
            type="button"
            className={`page-btn${p === currentPage ? ' active' : ''}`}
            onClick={() => onPageChange(p)}
            aria-current={p === currentPage ? 'page' : undefined}
          >
            {p}
          </button>
        ) : (
          <span key={`${p}-${idx}`} className="page-ellipsis">&hellip;</span>
        )
      )}

      <button
        type="button"
        className="page-btn nav-btn"
        onClick={() => onPageChange(currentPage + 1)}
        disabled={currentPage === totalPages}
        aria-label="Next page"
      >
        <i className="fas fa-chevron-right"></i>
      </button>
    </nav>
  );
};

export default Pagination;
