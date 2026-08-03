import React from 'react';
import './LoadingSpinner.css';

const SIZES = {
  sm: '1.25rem',
  md: '2rem',
  lg: '3rem'
};

// Every page previously hand-rolled its own spinner wrapper with slightly
// different sizing/centering. One shared component so loading states look
// and behave the same everywhere.
const LoadingSpinner = ({ label = 'Loading...', size = 'md', fullHeight = false }) => {
  const dimension = SIZES[size] || SIZES.md;

  return (
    <div className={`loading-spinner-block${fullHeight ? ' loading-spinner-full' : ''}`}>
      <div
        className="spinner-border text-primary"
        role="status"
        style={{ width: dimension, height: dimension }}
      >
        <span className="visually-hidden">{label}</span>
      </div>
      {label && size !== 'sm' && <p className="mt-2 text-muted mb-0">{label}</p>}
    </div>
  );
};

export default LoadingSpinner;
