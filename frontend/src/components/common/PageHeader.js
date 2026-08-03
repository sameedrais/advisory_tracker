import React from 'react';
import './PageHeader.css';

// Every page previously picked its own ad hoc heading level/size for "the
// page title" (h1.h3, h1.h2, bare h1, bare h2, display-6, ...) with no
// shared component - one consistent title treatment for all of them.
const PageHeader = ({ icon, title, subtitle, actions }) => (
  <div className="page-header">
    <div className="page-header-text">
      <h1 className="page-header-title">
        {icon && <i className={`${icon} page-header-icon`}></i>}
        {title}
      </h1>
      {subtitle && <p className="page-header-subtitle">{subtitle}</p>}
    </div>
    {actions && <div className="page-header-actions">{actions}</div>}
  </div>
);

export default PageHeader;
