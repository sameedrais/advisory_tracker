import React from 'react';
import Modal from '../common/Modal';
import './TeamMembersModal.css';

const getInitials = (user) => {
  const initials = `${(user.first_name || '').charAt(0)}${(user.last_name || '').charAt(0)}`.toUpperCase();
  return initials || (user.username || user.email || '?').charAt(0).toUpperCase();
};

const formatRole = (role) => {
  if (!role) return 'Member';
  return role.split('_').map((word) => word.charAt(0).toUpperCase() + word.slice(1)).join(' ');
};

const MemberRow = ({ member }) => (
  <div className="member-row">
    <span className="member-avatar">{getInitials(member)}</span>
    <div className="member-info">
      <span className="member-name">{member.first_name} {member.last_name}</span>
      <span className="member-email">{member.email}</span>
    </div>
    <span className="member-role-badge">{formatRole(member.role)}</span>
  </div>
);

const TeamMembersModal = ({ team, members, onClose }) => {
  return (
    <Modal
      title="Team Members"
      subtitle={`${team.name} Team`}
      onClose={onClose}
      size="md"
      footer={<button className="btn btn-secondary" onClick={onClose}>Close</button>}
    >
      <div className="team-members-modal">
        {members.length === 0 ? (
          <p className="text-muted no-members-message">No users are currently assigned to this team.</p>
        ) : (
          <section className="member-section">
            <h5 className="member-section-title">Members ({members.length})</h5>
            <div className="member-list">
              {members.map((member) => (
                <MemberRow key={member.id} member={member} />
              ))}
            </div>
          </section>
        )}
      </div>
    </Modal>
  );
};

export default TeamMembersModal;
