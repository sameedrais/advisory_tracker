import React, { useState, useEffect } from 'react';
import { toast } from 'react-toastify';
import userService from '../../services/userService';
import apiClient from '../../services/api';

const PushToTeamModal = ({ sheet, onClose, onPushSuccess }) => {
  const [users, setUsers] = useState([]);
  const [selectedUserId, setSelectedUserId] = useState('');
  const [loading, setLoading] = useState(false);
  const [usersLoading, setUsersLoading] = useState(true);

  useEffect(() => {
    fetchUsers();
  }, []);

  const fetchUsers = async () => {
    try {
      setUsersLoading(true);
      // Fetch users list from database
      const response = await apiClient.get('/admin/users');
      setUsers(response.data);
    } catch (error) {
      console.error('Error fetching users:', error);
      toast.error('Failed to fetch users');
    } finally {
      setUsersLoading(false);
    }
  };

  const handlePush = async () => {
    if (!selectedUserId) {
      toast.warning('Please select a user');
      return;
    }

    try {
      setLoading(true);
      const userId = parseInt(selectedUserId);
      const selectedUser = users.find(u => u.id === userId);
      
      // Use assignSheetToUsers endpoint
      await userService.assignSheetToUsers(sheet.id, [userId]);
      
      toast.success(`Sheet successfully assigned to ${selectedUser ? `${selectedUser.first_name} ${selectedUser.last_name}` : 'the user'}`);
      onPushSuccess();
      onClose();
    } catch (error) {
      console.error('Error assigning sheet:', error);
      toast.error(error.error || error.message || 'Failed to assign sheet');
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="modal-overlay">
      <div className="modal-content">
        <div className="modal-header">
          <h3>Push Sheet to User</h3>
          <button className="btn-close" onClick={onClose}>&times;</button>
        </div>
        
        <div className="modal-body">
          <div className="sheet-details mb-3">
            <p><strong>Sheet:</strong> {sheet.title || 'Untitled'}</p>
            <p><strong>Month:</strong> {sheet.month_year}</p>
          </div>

          <div className="form-group mb-3">
            <label className="form-label">Select User</label>
            {usersLoading ? (
              <div className="loading-spinner-sm"></div>
            ) : (
              <select 
                className="form-select"
                value={selectedUserId}
                onChange={(e) => setSelectedUserId(e.target.value)}
                disabled={loading}
              >
                <option value="">-- Select User --</option>
                {users
                  .filter(user => user.role !== 'admin') // Remove System Administrators
                  .map(user => (
                    <option key={user.id} value={user.id}>
                      {user.first_name} {user.last_name} ({user.team || 'No Team'})
                    </option>
                  ))
                }
              </select>
            )}
            <small className="text-muted">
              Note: Assigning to a user will also ensure the sheet is assigned to their team.
            </small>
          </div>
        </div>

        <div className="modal-footer">
          <button 
            className="btn btn-secondary" 
            onClick={onClose}
            disabled={loading}
          >
            Cancel
          </button>
          <button 
            className="btn btn-primary" 
            onClick={handlePush}
            disabled={loading || !selectedUserId}
          >
            {loading ? 'Assigning...' : 'Assign to User'}
          </button>
        </div>
      </div>

      <style jsx>{`
        .modal-overlay {
          position: fixed;
          top: 0;
          left: 0;
          right: 0;
          bottom: 0;
          background: rgba(0, 0, 0, 0.5);
          display: flex;
          align-items: center;
          justify-content: center;
          z-index: 1000;
        }
        .modal-content {
          background: white;
          padding: 20px;
          border-radius: 8px;
          min-width: 400px;
          box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        }
        .modal-header {
          display: flex;
          justify-content: space-between;
          align-items: center;
          border-bottom: 1px solid #eee;
          padding-bottom: 10px;
          margin-bottom: 15px;
        }
        .btn-close {
          background: none;
          border: none;
          font-size: 24px;
          cursor: pointer;
        }
        .mb-3 { margin-bottom: 1rem; }
        .modal-footer {
          border-top: 1px solid #eee;
          padding-top: 15px;
          margin-top: 15px;
          display: flex;
          justify-content: flex-end;
          gap: 10px;
        }
        .form-label { display: block; margin-bottom: 5px; }
        .form-select { width: 100%; padding: 8px; border-radius: 4px; border: 1px solid #ddd; }
        .loading-spinner-sm { width: 20px; height: 20px; border: 2px solid #f3f3f3; border-top: 2px solid #3498db; border-radius: 50%; animation: spin 2s linear infinite; }
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
      `}</style>
    </div>
  );
};

export default PushToTeamModal;
