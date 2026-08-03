import React, { useState, useEffect } from 'react';
import { toast } from 'react-toastify';
import userService from '../../services/userService';
import apiClient from '../../services/api';
import Modal from '../common/Modal';
import LoadingSpinner from '../common/LoadingSpinner';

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
    <Modal
      title="Push Sheet to User"
      onClose={onClose}
      size="sm"
      footer={(
        <>
          <button className="btn btn-secondary" onClick={onClose} disabled={loading}>
            Cancel
          </button>
          <button
            className="btn btn-primary"
            onClick={handlePush}
            disabled={loading || !selectedUserId}
          >
            {loading ? 'Assigning...' : 'Assign to User'}
          </button>
        </>
      )}
    >
      <div className="mb-3">
        <p className="mb-1"><strong>Sheet:</strong> {sheet.title || 'Untitled'}</p>
        <p className="mb-0"><strong>Month:</strong> {sheet.month_year}</p>
      </div>

      <div className="mb-3">
        <label className="form-label">Select User</label>
        {usersLoading ? (
          <LoadingSpinner size="sm" label="" />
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
    </Modal>
  );
};

export default PushToTeamModal;
