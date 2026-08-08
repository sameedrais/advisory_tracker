const db = require('../config/db');
const SheetResponse = require('../models/SheetResponse');
const NotificationService = require('./NotificationService');
const EditedEntriesTrackingService = require('./EditedEntriesTrackingService');
const { logSheetChange } = require('../utils/auditLogger');
const { filterResponseUpdate } = require('../validators/sheetResponseValidator');

class SheetResponseService {
  // Get team-specific sheet entries (their copy to work on)
  static async getTeamSheetEntries(sheetId, teamId, userId) {
    try {
      // Check if user belongs to the team
      const teamMember = await db('users')
        .where({ id: userId, team_id: teamId })
        .first();

      if (!teamMember) {
        throw new Error('User does not belong to this team');
      }

      // Get team sheet assignment
      const teamSheet = await db('team_sheets')
        .where({ sheet_id: sheetId, team_id: teamId })
        .first();

      if (!teamSheet) {
        throw new Error('Sheet not assigned to this team');
      }

      const teamSheetId = teamSheet.id;

      // Get or initialize team responses
      let responses = await SheetResponse.findByTeamSheetId(teamSheetId);
      
      if (responses.length === 0) {
        // Initialize responses by copying original entries
        responses = await SheetResponse.initializeTeamResponses(teamSheetId, sheetId);
      }

      return responses;
    } catch (error) {
      throw new Error(`Failed to get team sheet entries: ${error.message}`);
    }
  }

  // Update a specific entry for a team
  static async updateTeamSheetEntry(responseId, updateData, userId) {
    try {
      // Get the response to verify ownership
      const response = await SheetResponse.findById(responseId);
      if (!response) {
        throw new Error('Sheet response not found');
      }

      // Verify user belongs to the team
      const db = require('../config/db');
      const teamMemberResult = await db('users as u')
        .join('team_sheets as ts', 'u.team_id', 'ts.team_id')
        .where('u.id', userId)
        .where('ts.id', response.team_sheet_id)
        .select('u.id')
        .first();

      if (!teamMemberResult) {
        throw new Error('User not authorized to edit this response');
      }

      // Update the response
      updateData.updated_by = userId;
      const updatedResponse = await SheetResponse.update(responseId, updateData);

      // Update team sheet status to in_progress if not already
      await db('team_sheets')
        .where('id', response.team_sheet_id)
        .where('status', 'assigned')
        .update({
          status: 'in_progress',
          started_at: db.raw('COALESCE(started_at, CURRENT_TIMESTAMP)'),
          started_by: userId
        });

      // Get team and sheet info for notification
      const notificationData = await db('team_sheets as ts')
        .join('sheets as s', 'ts.sheet_id', 's.id')
        .join('teams as t', 'ts.team_id', 't.id')
        .join('users as u', 'u.id', userId)
        .where('ts.id', response.team_sheet_id)
        .select(
          's.title as sheet_name',
          't.name as team_name',
          'ts.sheet_id',
          'ts.team_id',
          'u.username as updated_by_name'
        )
        .first();

      if (notificationData) {
        const { sheet_name, team_name, sheet_id, team_id, updated_by_name } = notificationData;

        // Send notification to admin about the update
        await NotificationService.createNotification({
          user_id: userId,
          type: 'team_entry_updated',
          title: 'Team Entry Updated',
          message: `${updated_by_name} from ${team_name} team updated an entry in "${sheet_name}"`,
          data: {
            sheet_id,
            team_id,
            response_id: responseId,
            updated_by: userId,
            sheet_name,
            team_name,
            action: 'entry_updated'
          }
        });

        // If entry is marked as completed/patched, send special notification
        if (updateData.status && ['completed', 'patched', 'closed'].includes(updateData.status.toLowerCase())) {
          await NotificationService.createNotification({
            user_id: userId,
            type: 'entry_completed',
            title: 'Entry Marked as Completed',
            message: `${updated_by_name} from ${team_name} team completed patching for an entry in "${sheet_name}"`,
            data: {
              sheet_id,
              team_id,
              response_id: responseId,
              updated_by: userId,
              sheet_name,
              team_name,
              action: 'entry_completed',
              completion_status: updateData.status
            }
          });
        }
      }

      return updatedResponse;
    } catch (error) {
      throw new Error(`Failed to update team sheet entry: ${error.message}`);
    }
  }

  // Get all team responses for a sheet (admin view)
  static async getAllTeamResponses(sheetId) {
    try {
      const summary = await SheetResponse.getSheetResponsesSummary(sheetId);
      return summary;
    } catch (error) {
      throw new Error(`Failed to get team responses: ${error.message}`);
    }
  }

  // Get detailed responses for a specific team
  static async getTeamDetailedResponses(sheetId, teamId) {
    try {
      const responses = await SheetResponse.findByTeamSheet(sheetId, teamId);
      return responses;
    } catch (error) {
      throw new Error(`Failed to get team detailed responses: ${error.message}`);
    }
  }

  // Mark team responses as completed
  static async markTeamSheetCompleted(sheetId, teamId, userId) {
    console.log('📝 markTeamSheetCompleted called:');
    console.log('  - Sheet ID:', sheetId);
    console.log('  - Team ID:', teamId);
    console.log('  - User ID:', userId);
    
    try {
      // Verify user belongs to the team
      const teamMember = await db('users')
        .where({ id: userId, team_id: teamId })
        .first();

      if (!teamMember) {
        throw new Error('User does not belong to this team');
      }
      console.log('✅ User belongs to team');

      // Update team sheet status
      const updatedAssignment = await db('team_sheets')
        .where({ sheet_id: sheetId, team_id: teamId })
        .update({
          status: 'completed',
          completed_at: db.fn.now(),
          completed_by: userId
        })
        .returning('*');

      if (updatedAssignment.length === 0) {
        throw new Error('Team sheet assignment not found');
      }
      console.log('✅ Updated team sheet status to completed');

      // Get notification data
      const notificationData = await db('sheets as s')
        .join('teams as t', 't.id', teamId)
        .join('users as u', 'u.id', userId)
        .where('s.id', sheetId)
        .select(
          's.title as sheet_name',
          's.title as sheet_title', 
          't.name as team_name',
          'u.username as completed_by_name'
        )
        .first();

      // Admin notifications for sheet completion have been removed
      // Admins will only receive patching reminder notifications

      return updatedAssignment[0];
    } catch (error) {
      console.error('❌ Error in markTeamSheetCompleted:', error);
      throw new Error(`Failed to mark team sheet as completed: ${error.message}`);
    }
  }

  /**
   * Fetch the sheet_responses row identified by responseId, scoped to the
   * caller's team - shared by every write path below. Returns null if the
   * response doesn't exist or belongs to another team.
   */
  static async getOwnedResponse(responseId, teamId) {
    return db('sheet_responses')
      .join('team_sheets', 'sheet_responses.team_sheet_id', 'team_sheets.id')
      .where('sheet_responses.id', responseId)
      .andWhere('team_sheets.team_id', teamId)
      .select('sheet_responses.*', 'team_sheets.sheet_id')
      .first();
  }

  /**
   * Full-field team response update. Powers
   * PUT /team-responses/responses/:responseId/status.
   */
  static async updateResponseStatus(response, updateData, user) {
    const filteredUpdateData = filterResponseUpdate(updateData);
    filteredUpdateData.updated_by = user.id;
    filteredUpdateData.updated_at = db.fn.now();

    const updatedResponse = await SheetResponse.update(response.id, filteredUpdateData);
    const changedFields = Object.keys(filteredUpdateData).filter(key => !['updated_by', 'updated_at'].includes(key));

    logSheetChange({
      action: 'status_update',
      user,
      sheetId: response.sheet_id,
      teamId: user.team_id,
      responseId: response.id,
      entryId: response.original_entry_id,
      before: response,
      after: updatedResponse,
      fields: changedFields,
    });

    await EditedEntriesTrackingService.trackEntryEdit(user.id, response.sheet_id, response.original_entry_id, response.id)
      .catch(err => console.error('Failed to track edit:', err));

    await this._notifyResponseUpdated(response, user, changedFields, updateData.status);

    return updatedResponse;
  }

  /**
   * Status/comments/implementation-date-only update. Deliberately allowed
   * even after the sheet has been submitted (status 'completed'), unlike
   * updateResponseStatus above. Powers
   * PUT /team-responses/responses/:responseId/status-comments.
   */
  static async updateResponseStatusComments(response, updateData, user) {
    const allowedFields = ['status', 'current_status', 'comments', 'implementation_date'];
    const filteredUpdateData = {};
    Object.keys(updateData).forEach(key => {
      if (allowedFields.includes(key) && updateData[key] !== undefined) {
        filteredUpdateData[key] = updateData[key] === '' ? null : updateData[key];
      }
    });
    filteredUpdateData.updated_by = user.id;
    filteredUpdateData.updated_at = db.fn.now();

    const [updatedResponse] = await db('sheet_responses')
      .where('id', response.id)
      .update(filteredUpdateData)
      .returning('*');

    logSheetChange({
      action: 'status_comments_update',
      user,
      sheetId: response.sheet_id,
      teamId: user.team_id,
      responseId: response.id,
      entryId: updatedResponse.original_entry_id,
      before: response,
      after: updatedResponse,
      fields: allowedFields,
    });

    if (updatedResponse.original_entry_id) {
      await EditedEntriesTrackingService.ensureTableExists();
      await EditedEntriesTrackingService.trackEntryEdit(user.id, response.sheet_id, updatedResponse.original_entry_id, response.id)
        .catch(err => console.error('Failed to track entry edit:', err));
    }

    // Admin notifications for status/comments updates were removed - admins
    // only receive patching reminder notifications for this path.

    return updatedResponse;
  }

  /**
   * Save-as-draft: same field set as updateResponseStatus, but also bumps
   * the team_sheets assignment to in_progress on first save. Powers
   * PUT /team-responses/responses/:responseId/draft.
   */
  static async saveResponseDraft(response, updateData, user) {
    const filteredUpdateData = filterResponseUpdate(updateData);
    filteredUpdateData.updated_by = user.id;
    filteredUpdateData.updated_at = db.fn.now();

    const [updatedResponse] = await db('sheet_responses')
      .where('id', response.id)
      .update(filteredUpdateData)
      .returning('*');

    logSheetChange({
      action: 'draft_save',
      user,
      sheetId: response.sheet_id,
      teamId: user.team_id,
      responseId: response.id,
      entryId: updatedResponse.original_entry_id,
      before: response,
      after: updatedResponse,
      fields: Object.keys(filteredUpdateData),
    });

    if (updatedResponse.original_entry_id) {
      await EditedEntriesTrackingService.ensureTableExists();
      await EditedEntriesTrackingService.trackEntryEdit(user.id, response.sheet_id, updatedResponse.original_entry_id, response.id)
        .catch(err => console.error('Failed to track entry edit:', err));
    }

    await db('team_sheets')
      .where('id', response.team_sheet_id)
      .where('status', 'assigned')
      .update({
        status: 'in_progress',
        started_at: db.raw('COALESCE(started_at, CURRENT_TIMESTAMP)'),
        started_by: user.id
      });

    await this._notifyDraftSaved(response, user);

    return updatedResponse;
  }

  /** Mark a single response as completed. Powers PUT .../responses/:responseId/complete. */
  static async completeResponse(response, user, { comments, completion_notes, patch_applied_date }) {
    const updatedResponse = await SheetResponse.update(response.id, {
      status: 'completed',
      comments: comments !== undefined ? comments : response.comments,
      completion_notes: completion_notes || response.completion_notes,
      patch_applied_date: patch_applied_date || new Date().toISOString().split('T')[0]
    });

    logSheetChange({
      action: 'complete_row',
      user,
      sheetId: response.sheet_id,
      teamId: user.team_id,
      responseId: response.id,
      entryId: response.original_entry_id,
      before: response,
      after: updatedResponse,
      fields: ['status', 'comments', 'completion_notes', 'patch_applied_date'],
    });

    const details = await db('sheet_entries')
      .leftJoin('sheets', 'sheet_entries.sheet_id', 'sheets.id')
      .where('sheet_entries.id', response.original_entry_id)
      .select('sheet_entries.product_name', 'sheet_entries.cve', 'sheets.title as sheet_title')
      .first();

    await NotificationService.createNotification({
      title: `Entry Completed: ${details?.product_name || 'Entry'}`,
      message: `Team "${user.team_name}" marked entry as completed for sheet "${details?.sheet_title}"`,
      type: 'entry_completed',
      data: {
        response_id: response.id,
        team_id: user.team_id,
        team_name: user.team_name,
        sheet_id: response.sheet_id,
        product_name: details?.product_name,
        cve: details?.cve,
        completion_notes,
        patch_applied_date
      }
    }).catch(err => console.error('Failed to create completion notification:', err));

    return updatedResponse;
  }

  /** Mark every response on a team's assignment as completed in one transaction. */
  static async completeTeamSheetBulk(sheetId, user, completionNotes) {
    let completedCount = 0;
    let sheetTitle = null;
    let completedResponseIds = [];
    let previousStatuses = [];

    await db.transaction(async (trx) => {
      const teamSheet = await trx('team_sheets')
        .where({ sheet_id: sheetId, team_id: user.team_id })
        .first();

      if (!teamSheet) {
        throw new Error('No responses found for this team and sheet');
      }

      const responses = await trx('sheet_responses').where('team_sheet_id', teamSheet.id);
      if (responses.length === 0) {
        throw new Error('No responses found for this team and sheet');
      }

      completedResponseIds = responses.map(r => r.id);
      previousStatuses = [...new Set(responses.map(r => r.status ?? null))];

      await trx('sheet_responses')
        .where('team_sheet_id', teamSheet.id)
        .update({
          status: 'completed',
          completion_notes: completionNotes || 'Bulk completion by team',
          patch_applied_date: new Date().toISOString().split('T')[0],
          updated_at: new Date()
        });

      // Mark the assignment itself complete, not just the individual
      // responses - otherwise the sheet never shows as submitted to admins
      // and the unlock endpoint (which requires status 'completed') can
      // never be used.
      await trx('team_sheets')
        .where('id', teamSheet.id)
        .update({
          status: 'completed',
          completed_at: new Date(),
          completed_by: user.id,
          updated_at: new Date()
        });

      const sheet = await trx('sheets').where('id', sheetId).first();
      sheetTitle = sheet?.title;
      completedCount = responses.length;
    });

    logSheetChange({
      action: 'complete_sheet_bulk',
      user,
      sheetId,
      teamId: user.team_id,
      changes: {
        status: { from: previousStatuses, to: 'completed' },
        completion_notes: { to: completionNotes || 'Bulk completion by team' },
      },
      extra: { response_ids: completedResponseIds, affected_count: completedCount },
    });

    await NotificationService.createNotification({
      title: `Team Sheet Completed: ${sheetTitle || 'Sheet'}`,
      message: `Team "${user.team_name}" has completed all entries for sheet "${sheetTitle}". Total entries: ${completedCount}`,
      type: 'team_sheet_completed',
      data: {
        sheet_id: sheetId,
        team_id: user.team_id,
        team_name: user.team_name,
        sheet_name: sheetTitle,
        total_entries: completedCount,
        completion_notes: completionNotes
      }
    }).catch(err => console.error('Failed to create sheet completion notification:', err));

    return { completedCount };
  }

  /** Reset a completed team_sheets assignment back to in_progress. */
  static async unlockTeamSheet(sheetId, teamId, reason, adminUser) {
    const teamSheet = await db('team_sheets')
      .join('teams', 'team_sheets.team_id', 'teams.id')
      .where('team_sheets.sheet_id', sheetId)
      .where('team_sheets.team_id', teamId)
      .select('team_sheets.*', 'teams.name as team_name')
      .first();

    if (!teamSheet) {
      return { error: 'not_found' };
    }
    if (teamSheet.status !== 'completed') {
      return { error: 'not_completed' };
    }

    await db('team_sheets')
      .where('id', teamSheet.id)
      .update({ status: 'in_progress', completed_at: null, updated_at: db.fn.now() });

    const teamMembers = await db('users').where('team_id', teamId).select('id');
    for (const member of teamMembers) {
      await NotificationService.createNotification({
        user_id: member.id,
        type: 'sheet_unlocked',
        title: 'Sheet Unlocked',
        message: `Your sheet "${teamSheet.sheet_title || 'Sheet'}" has been unlocked by an administrator. You can now continue working on it.`,
        data: { sheet_id: sheetId, team_id: teamId, team_name: teamSheet.team_name, unlocked_by: adminUser.username, reason, action: 'sheet_unlocked' }
      }).catch(err => console.error('Failed to notify team member of unlock:', err));
    }

    const otherAdmins = await db('users')
      .join('roles', 'users.role_id', 'roles.id')
      .where('roles.name', 'admin')
      .where('users.id', '!=', adminUser.id)
      .select('users.id');
    for (const admin of otherAdmins) {
      await NotificationService.createNotification({
        user_id: adminUser.id,
        admin_id: admin.id,
        type: 'admin_sheet_unlocked',
        title: 'Sheet Unlocked by Admin',
        message: `${adminUser.username} unlocked sheet for ${teamSheet.team_name} team. Reason: ${reason}`,
        data: { sheet_id: sheetId, team_id: teamId, team_name: teamSheet.team_name, unlocked_by: adminUser.username, reason, action: 'admin_sheet_unlocked' }
      }).catch(err => console.error('Failed to notify admins of unlock:', err));
    }

    return { teamSheet };
  }

  /**
   * Team's assigned sheets with progress counts. Was previously implemented
   * with Objection's .query()/.withGraphFetched(), which this codebase never
   * wires up (no Model.knex() call anywhere) - every call threw. Rewritten
   * in plain knex, matching the response shape the frontend already expects.
   */
  static async getMySheets(teamId) {
    // sheet_responses has no sheet_id/team_id column of its own - both are
    // only reachable through team_sheets, same as every other query in this
    // file. sheets' display column is `title`, not `name`.
    const sheetIds = await db('sheet_responses as sr')
      .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
      .where('ts.team_id', teamId)
      .distinct('ts.sheet_id')
      .pluck('ts.sheet_id');

    return Promise.all(sheetIds.map(async (sheetId) => {
      const sheet = await db('sheets')
        .where('id', sheetId)
        .select('id', 'title', 'description', 'created_at', 'status')
        .first();

      const responses = await db('sheet_responses as sr')
        .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
        .where('ts.sheet_id', sheetId)
        .where('ts.team_id', teamId);

      const completedResponses = responses.filter(r => ['completed', 'patched', 'closed'].includes(r.status?.toLowerCase()));

      return {
        id: sheetId,
        name: sheet?.title,
        description: sheet?.description,
        created_at: sheet?.created_at,
        status: sheet?.status,
        total_entries: responses.length,
        completed_entries: completedResponses.length,
        is_completed: completedResponses.length === responses.length && responses.length > 0
      };
    }));
  }

  /**
   * Per-team completion progress for the admin dashboard. Same Objection ->
   * knex rewrite as getMySheets above.
   */
  static async getTeamProgress(teamId = null) {
    let teamsQuery = db('teams');
    if (teamId) teamsQuery = teamsQuery.where('id', teamId);
    const teams = await teamsQuery;

    return Promise.all(teams.map(async (team) => {
      const memberCount = await db('users').where('team_id', team.id).count('* as count').first();
      const responses = await db('sheet_responses as sr')
        .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
        .join('sheets as s', 'ts.sheet_id', 's.id')
        .where('ts.team_id', team.id)
        .select('sr.*', 's.title as sheet_name', 'ts.sheet_id as sheet_id');

      const completedResponses = responses.filter(r => ['completed', 'patched', 'closed'].includes(r.status?.toLowerCase()));

      const groupedBySheet = responses.reduce((acc, response) => {
        if (!acc[response.sheet_id]) {
          acc[response.sheet_id] = { sheet_name: response.sheet_name, total: 0, completed: 0 };
        }
        acc[response.sheet_id].total++;
        if (['completed', 'patched', 'closed'].includes(response.status?.toLowerCase())) {
          acc[response.sheet_id].completed++;
        }
        return acc;
      }, {});

      return {
        team_id: team.id,
        team_name: team.name,
        total_entries: responses.length,
        completed_entries: completedResponses.length,
        progress_percentage: responses.length > 0 ? Math.round((completedResponses.length / responses.length) * 100) : 0,
        sheets: Object.values(groupedBySheet),
        member_count: parseInt(memberCount.count, 10) || 0
      };
    }));
  }

  static async _notifyResponseUpdated(response, user, changedFields, newStatus) {
    try {
      const details = await db('sheet_responses as sr')
        .join('sheet_entries as se', 'sr.original_entry_id', 'se.id')
        .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
        .join('teams as t', 'ts.team_id', 't.id')
        .join('sheets as s', 'ts.sheet_id', 's.id')
        .join('users as u', 'u.id', user.id)
        .where('sr.id', response.id)
        .select('se.product_name', 't.name as team_name', 's.title as sheet_title', 'u.username as updated_by_name')
        .first();

      if (!details) return;

      await NotificationService.createNotification({
        user_id: user.id,
        type: 'team_response_updated',
        title: 'Team Response Updated',
        message: `${details.updated_by_name} from ${details.team_name} updated "${details.product_name}" in sheet "${details.sheet_title}"`,
        data: {
          response_id: response.id,
          team_id: user.team_id,
          team_name: details.team_name,
          sheet_id: response.sheet_id,
          product_name: details.product_name,
          action: 'response_updated',
          updated_fields: changedFields
        }
      });

      if (newStatus && ['in_progress', 'pending_patch', 'completed'].includes(newStatus.toLowerCase())) {
        await NotificationService.createNotification({
          user_id: user.id,
          type: 'team_status_changed',
          title: `Status Changed to ${newStatus}`,
          message: `${details.updated_by_name} from ${details.team_name} changed status to "${newStatus}" for "${details.product_name}"`,
          data: {
            response_id: response.id,
            team_id: user.team_id,
            team_name: details.team_name,
            sheet_id: response.sheet_id,
            product_name: details.product_name,
            action: 'status_changed',
            new_status: newStatus
          }
        });
      }
    } catch (notificationError) {
      console.error('Failed to create update notification:', notificationError);
    }
  }

  static async _notifyDraftSaved(response, user) {
    try {
      const details = await db('sheet_responses as sr')
        .join('team_sheets as ts', 'sr.team_sheet_id', 'ts.id')
        .join('teams as t', 'ts.team_id', 't.id')
        .join('sheets as s', 'ts.sheet_id', 's.id')
        .join('users as u', 'u.id', user.id)
        .where('sr.id', response.id)
        .select('t.name as team_name', 's.title as sheet_title', 'u.username as updated_by_name')
        .first();

      if (!details) return;

      await NotificationService.createNotification({
        user_id: user.id,
        type: 'team_draft_saved',
        title: 'Team Draft Saved',
        message: `${details.updated_by_name} from ${details.team_name} saved a draft in sheet "${details.sheet_title}"`,
        data: {
          response_id: response.id,
          team_id: user.team_id,
          team_name: details.team_name,
          sheet_id: response.sheet_id,
          action: 'draft_saved'
        }
      });
    } catch (notificationError) {
      console.error('Failed to create draft notification:', notificationError);
    }
  }

  // Initialize responses when a sheet is assigned to teams
  static async initializeTeamSheetResponses(sheetId, teamIds, assignedBy) {
    try {
      const db = require('../config/db');
      const results = [];

      for (const teamId of teamIds) {
        // Get or create team sheet assignment
        let teamSheet = await db('team_sheets')
          .where({ sheet_id: sheetId, team_id: teamId })
          .first();

        let teamSheetId;
        if (!teamSheet) {
          // Create team sheet assignment
          const newTeamSheet = await db('team_sheets')
            .insert({
              sheet_id: sheetId,
              team_id: teamId,
              status: 'assigned',
              assigned_by: assignedBy
            })
            .returning(['id']);
          teamSheetId = newTeamSheet[0].id;
        } else {
          teamSheetId = teamSheet.id;
        }

        // Initialize responses for this team
        const responses = await SheetResponse.initializeTeamResponses(teamSheetId, sheetId);
        results.push({
          team_id: teamId,
          team_sheet_id: teamSheetId,
          responses_count: responses.length
        });
      }

      return results;
    } catch (error) {
      throw new Error(`Failed to initialize team sheet responses: ${error.message}`);
    }
  }
}

module.exports = SheetResponseService;
