import React, { useEffect } from 'react';
import './Modal.css';

// Shared overlay shell - previously three different, mutually-incompatible
// modal implementations coexisted in this codebase (a <style jsx> block that
// wasn't actually scoped since this project has no styled-jsx plugin, a
// second hand-rolled CSS-file version with the same global class names, and
// hand-toggled Bootstrap .modal markup). This is the one to build on going
// forward; existing dialogs are being migrated onto it incrementally.
const Modal = ({ title, subtitle, onClose, children, footer, size = 'md', closeOnOverlayClick = true }) => {
  useEffect(() => {
    const onKeyDown = (e) => {
      if (e.key === 'Escape') onClose?.();
    };
    document.addEventListener('keydown', onKeyDown);
    return () => document.removeEventListener('keydown', onKeyDown);
  }, [onClose]);

  return (
    <div
      className="app-modal-overlay"
      onClick={closeOnOverlayClick ? onClose : undefined}
    >
      <div
        className={`app-modal-content app-modal-${size}`}
        onClick={(e) => e.stopPropagation()}
        role="dialog"
        aria-modal="true"
        aria-label={typeof title === 'string' ? title : undefined}
      >
        {title && (
          <div className="app-modal-header">
            <div>
              <h3>{title}</h3>
              {subtitle && <p className="app-modal-subtitle">{subtitle}</p>}
            </div>
            <button className="app-modal-close" onClick={onClose} aria-label="Close">&times;</button>
          </div>
        )}

        <div className="app-modal-body">{children}</div>

        {footer && <div className="app-modal-footer">{footer}</div>}
      </div>
    </div>
  );
};

export default Modal;
