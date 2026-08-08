const express = require('express');
const jwt = require('jsonwebtoken');
const router = express.Router();

// Store active SSE connections
const sseClients = new Map();

/**
 * @route GET /api/sse/subscribe
 * @desc Subscribe to server-sent events for real-time updates
 * @access Private (All authenticated users)
 */
router.get('/subscribe', async (req, res) => {
  // Get token from query parameter since EventSource doesn't support custom headers
  const token = req.query.token || req.headers.authorization?.replace('Bearer ', '');

  if (!token) {
    return res.status(401).json({ message: 'No token provided' });
  }

  try {
    // Verify token. Pinning the algorithm (see middlewares/auth.js for the
    // same fix) stops a token forged with alg:"none" or a different
    // algorithm from being accepted here.
    const decoded = jwt.verify(token, process.env.JWT_SECRET, { algorithms: ['HS256'] });

    // The decoded JWT used to be trusted as-is, with no database lookup - so a
    // token for a deleted or deactivated user kept a live stream until it
    // expired (24h), and a forged token for a user id that never existed was
    // accepted outright. Verified during the audit: the same token that the
    // normal auth middleware rejected with 401 opened a stream here. Re-check
    // the user against the database, exactly as middlewares/auth.js does.
    const db = require('../config/db');
    const dbUser = await db('users')
      .select('users.id', 'users.email', 'users.is_active', 'users.team_id', 'roles.name as role')
      .leftJoin('roles', 'users.role_id', 'roles.id')
      .where('users.id', decoded.userId)
      .first();

    if (!dbUser || !dbUser.is_active) {
      return res.status(401).json({ message: 'Invalid token or inactive user.' });
    }

    // Trust the database record, not the token payload - a token minted before
    // a role or team change must not keep its old privileges.
    const user = {
      userId: dbUser.id,
      email: dbUser.email,
      role: dbUser.role,
      team_id: dbUser.team_id
    };

    console.log(`✅ SSE subscription for user: ${user.email} (${user.role})`);

    // Set up SSE headers. The wildcard Access-Control-Allow-Origin that used
    // to be set here contradicted the restricted CORS policy in app.js and is
    // deliberately omitted so that policy applies to this route too.
    res.writeHead(200, {
      'Content-Type': 'text/event-stream',
      'Cache-Control': 'no-cache',
      'Connection': 'keep-alive',
      'Access-Control-Allow-Headers': 'Cache-Control'
    });

    const clientId = `user_${user.userId}_${Date.now()}`;
    
    // Check if this user already has a connection and close the old one
    const existingConnections = Array.from(sseClients.entries()).filter(([id, client]) => 
      client.userId === user.userId
    );
    
    if (existingConnections.length > 0) {
      console.log(`🔄 Closing ${existingConnections.length} existing connections for user ${user.userId}`);
      existingConnections.forEach(([existingId, existingClient]) => {
        try {
          existingClient.response.end();
        } catch (e) {
          // Connection might already be closed
        }
        sseClients.delete(existingId);
      });
    }
    
    // Store the client connection
    sseClients.set(clientId, {
      response: res,
      userId: user.userId,
      userRole: user.role,
      teamId: user.team_id,
      connectedAt: new Date()
    });

    console.log(`📡 SSE Client connected: ${clientId} (${sseClients.size} total clients)`);

    // Send initial connection confirmation
    res.write(`data: ${JSON.stringify({
      type: 'connected',
      message: 'Successfully connected to real-time updates',
      clientId: clientId,
      timestamp: new Date().toISOString()
    })}\n\n`);

    // Send heartbeat every 30 seconds to keep connection alive
    const heartbeat = setInterval(() => {
      if (sseClients.has(clientId)) {
        res.write(`data: ${JSON.stringify({
          type: 'heartbeat',
          timestamp: new Date().toISOString()
        })}\n\n`);
      } else {
        clearInterval(heartbeat);
      }
    }, 30000);

    // Handle client disconnection
    req.on('close', () => {
      console.log(`SSE Client disconnected: ${clientId}`);
      sseClients.delete(clientId);
      clearInterval(heartbeat);
    });

    req.on('error', (err) => {
      console.error(`SSE Client error for ${clientId}:`, err);
      sseClients.delete(clientId);
      clearInterval(heartbeat);
    });

  } catch (error) {
    console.error('SSE authentication error:', error);
    return res.status(401).json({ message: 'Invalid token' });
  }
});

/**
 * Send update to all connected SSE clients (admins and relevant team members)
 * @param {Object} data - Data to send to clients
 * @param {string} eventType - Type of event (optional)
 * @param {number} targetTeamId - Optional team ID to filter recipients
 */
function broadcastToAdmins(data, eventType = 'update', targetTeamId = null) {
  const message = JSON.stringify({
    type: eventType,
    data: data,
    timestamp: new Date().toISOString()
  });

  console.log(`📡 Broadcasting SSE message to clients: ${eventType}${targetTeamId ? ` (team ${targetTeamId})` : ' (all)'}`);

  let broadcastCount = 0;

  // Send to all connected clients (admins see everything, team members see relevant updates)
  sseClients.forEach((client, clientId) => {
    try {
      // Send to admins regardless of team
      if (client.userRole === 'admin') {
        client.response.write(`data: ${message}\n\n`);
        broadcastCount++;
      }
      // Send to team members only when the event is explicitly scoped to their
      // team. This previously read `!targetTeamId || client.teamId === targetTeamId`,
      // so an unscoped broadcast - which is how sheetEntries.js calls it - was
      // a no-op filter and fanned the full entry payload out to every
      // connected user regardless of team.
      else if (targetTeamId && client.teamId === targetTeamId) {
        client.response.write(`data: ${message}\n\n`);
        broadcastCount++;
      }
    } catch (error) {
      console.error(`❌ Error sending SSE message to client ${clientId}:`, error);
      // Remove broken connections
      sseClients.delete(clientId);
    }
  });

  console.log(`📤 SSE message sent to ${broadcastCount}/${sseClients.size} clients`);
}

/**
 * Get current SSE client statistics
 */
function getSSEStats() {
  return {
    totalClients: sseClients.size,
    clients: Array.from(sseClients.entries()).map(([clientId, client]) => ({
      clientId,
      userId: client.userId,
      userRole: client.userRole,
      teamId: client.teamId,
      connectedAt: client.connectedAt
    }))
  };
}

module.exports = { 
  router, 
  broadcastToAdmins, 
  getSSEStats 
};
