import React from 'react';
import './EmptyState.css';

// Every page previously hand-rolled its own "nothing here" markup with
// inconsistent heading levels and copy style. One shared component so empty
// states look and read the same everywhere.
const EmptyState = ({ icon = 'fas fa-inbox', title = 'Nothing here yet', message, children }) => (
  <div className="empty-state">
    <i className={`${icon} empty-state-icon`}></i>
    <h5 className="empty-state-title">{title}</h5>
    {message && <p className="empty-state-message mb-0">{message}</p>}
    {children}
  </div>
);

export default EmptyState;
