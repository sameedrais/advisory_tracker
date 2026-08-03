import React, { useState } from 'react';
import './TagInput.css';

// Free-text multi-value input (e.g. deployment sites for an entry). Type a
// value and press Enter/comma to add it as a chip; click the chip's x (or
// Backspace on an empty input) to remove it. No predefined value list is
// required - any team/site name can be typed.
const TagInput = ({ value = [], onChange, disabled = false, placeholder = 'Add site...', size = 'sm' }) => {
  const [draft, setDraft] = useState('');

  const commitDraft = () => {
    const next = draft.trim();
    if (!next) return;
    if (!value.some(v => v.toLowerCase() === next.toLowerCase())) {
      onChange([...value, next]);
    }
    setDraft('');
  };

  const handleKeyDown = (e) => {
    if (e.key === 'Enter' || e.key === ',') {
      e.preventDefault();
      commitDraft();
    } else if (e.key === 'Backspace' && !draft && value.length > 0) {
      onChange(value.slice(0, -1));
    }
  };

  const removeTag = (index) => {
    onChange(value.filter((_, i) => i !== index));
  };

  return (
    <div className={`tag-input tag-input-${size} ${disabled ? 'tag-input-disabled' : ''}`}>
      {value.map((tag, index) => (
        <span className="tag-input-chip" key={`${tag}-${index}`}>
          {tag}
          {!disabled && (
            <button
              type="button"
              className="tag-input-chip-remove"
              onClick={() => removeTag(index)}
              aria-label={`Remove ${tag}`}
            >
              &times;
            </button>
          )}
        </span>
      ))}
      {!disabled && (
        <input
          type="text"
          className="tag-input-field"
          value={draft}
          onChange={(e) => setDraft(e.target.value)}
          onKeyDown={handleKeyDown}
          onBlur={commitDraft}
          placeholder={value.length === 0 ? placeholder : ''}
          disabled={disabled}
        />
      )}
    </div>
  );
};

export default TagInput;
