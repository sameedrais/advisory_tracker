# Backend Documentation

Developer reference for the Advisory Tracker API. Everything here was read out of the source in `backend/src` and the live PostgreSQL schema — no assumed behaviour.

For install/run instructions see [`../SETUP.md`](../SETUP.md).

---

## Table of contents

1. [Folder structure](#1-folder-structure)
2. [Architecture](#2-architecture)
3. [Database schema (ER diagrams)](#3-database-schema-er-diagrams)
4. [Modules reference](#4-modules-reference)
5. [Class diagrams](#5-class-diagrams)
6. [API reference](#6-api-reference)
7. [Sequence diagrams](#7-sequence-diagrams)
8. [Known inconsistencies](#8-known-inconsistencies)

---

## 1. Folder structure

```
backend/
├── migrations/            48 Knex migration files - the source of truth for schema changes
├── seeds/                 6 seed files: roles/permissions, teams, admin user, vendors/products
├── scripts/               Standalone maintenance scripts, not imported by the running app
├── logs/                  Rotating audit + reminder logs written at runtime (gitignored)
├── uploads/               Uploaded spreadsheets, organised into YYYY-MM subfolders (gitignored)
└── src/
    ├── server.js          Entry point: tests the DB connection, then starts listening
    ├── app.js             Express wiring: middleware, route mounting, 404 + error handlers
    ├── config/
    │   ├── db.js          Creates and exports the shared Knex instance
    │   └── knexfile.js    Per-environment DB connection + migration/seed directory config
    ├── routes/            18 routers. Route definitions and guards only - no business logic
    ├── controllers/       17 controllers. Read the request, call a service, shape the response
    ├── services/          Business logic and all database access
    │   └── sheet/         SheetService split by concern (CRUD / distribution / views / export)
    ├── models/            Thin data-access classes over Knex, one per table
    ├── middlewares/       Auth, RBAC, team scoping, file upload, rate limiting
    ├── validators/        Request payload validation rules
    └── utils/             Cross-cutting helpers: logging, escaping, error types
```

### Key files

| File | Purpose |
|---|---|
| `app.js` | Applies helmet, CORS, morgan, JSON body parsing and the global rate limiter, then mounts all 18 routers under `/api/*`. Ends with the `/health` endpoint, a 404 handler and the central error handler. |
| `middlewares/auth.js` | The single authentication/authorisation module. Verifies the JWT, loads the user from the DB, and computes their effective permission list. |
| `middlewares/teamScope.js` | The single implementation of "does this user's team own this record?" — used everywhere instead of repeating the check per route. |
| `middlewares/uploadMiddleware.js` | Multer configuration for spreadsheet uploads: destination, filename sanitising, extension allow-list, size limit. |
| `routes/sse.js` | Server-Sent Events endpoint plus the `broadcastToAdmins` function other modules call to push live updates. |
| `services/sheet/` | The four services that together own the sheet lifecycle. `services/SheetService.js` is a thin facade re-exporting them. |
| `utils/auditLogger.js` | Writes a rotating, file-only audit trail of every team-sheet edit. |

---

## 2. Architecture

Requests flow in one direction: a router decides *who may call this*, a controller decides *what shape goes in and out*, and a service does *the actual work and database access*.

```mermaid
flowchart TD
    Client["Browser<br/>(React frontend)"]

    subgraph Express["Express application (app.js)"]
        Global["Global middleware<br/>helmet · CORS · morgan · JSON parser · apiLimiter"]
        Router["Routers (routes/*.js)<br/>path + guards only"]
        Guards["Guard middleware<br/>requireAuth · requireRole · requirePermission<br/>teamScope · uploadMiddleware"]
        Controller["Controllers (controllers/*.js)<br/>parse request → call service → send response"]
        Service["Services (services/*.js)<br/>business logic"]
        Model["Models (models/*.js)<br/>table-level queries"]
        ErrHandler["404 + central error handler"]
    end

    Knex["Knex query builder<br/>(config/db.js)"]
    DB[("PostgreSQL")]
    Disk[("uploads/ on disk")]
    SSE["SSE registry (routes/sse.js)<br/>in-memory Map of open connections"]

    Client -->|"HTTP + Bearer JWT"| Global
    Global --> Router
    Router --> Guards
    Guards -->|"rejected → 401/403"| Client
    Guards -->|"allowed"| Controller
    Controller --> Service
    Service --> Model
    Service --> Knex
    Model --> Knex
    Knex --> DB
    Controller -.->|"thrown errors"| ErrHandler
    ErrHandler --> Client

    Guards -.->|"multipart uploads<br/>written before controller runs"| Disk
    Service -.->|"reads saved file"| Disk

    Client -->|"EventSource<br/>?token=JWT"| SSE
    Service -.->|"broadcastToAdmins()"| SSE
    SSE -.->|"event stream"| Client
```

### Where the three cross-cutting concerns sit

**JWT authentication** — `middlewares/auth.js`, applied per-router or per-route. `requireAuth` verifies the token signature (pinned to HS256), then re-loads the user from the database on every request. The database record is trusted over the token payload, so a token minted before a role change, deactivation or deletion does not keep its old privileges. It also merges the user's role-level permissions with any per-user overrides into `req.user.permissions`, which `requirePermission` then checks.

**Multer uploads** — `middlewares/uploadMiddleware.js` runs *before* the controller. It writes the file to `uploads/YYYY-MM/` and rejects anything without an `.xlsx`, `.xls` or `.csv` extension or over the size limit. The controller only ever sees an already-validated file. `routes/customAdvisories.js` configures its own separate multer instance with a wider allow-list for advisory attachments.

**SSE** — `routes/sse.js` keeps an in-memory `Map` of open connections. It does *not* use `requireAuth`, because the browser's `EventSource` API cannot send an `Authorization` header; it hand-rolls the equivalent check on a token passed as a query parameter, including the same database re-check. Services call the exported `broadcastToAdmins()` to push updates.

---

## 3. Database schema (ER diagrams)

20 application tables (plus Knex's two bookkeeping tables). Split into four groups below. Only primary keys, foreign keys and the most important business columns are shown — timestamps and audit columns are omitted unless they drive behaviour.

### 3.1 Identity and access

Who a user is, what role they hold, and what that role can do.

```mermaid
erDiagram
    users {
        int id PK
        string username UK
        string email UK
        string password_hash
        int role_id FK
        int team_id FK
        boolean is_active
    }
    roles {
        int id PK
        string name
        boolean is_active
    }
    permissions {
        int id PK
        string name
        string resource
        string action
    }
    role_permissions {
        int id PK
        int role_id FK
        int permission_id FK
    }
    user_permissions {
        int id PK
        int user_id FK
        string permission
    }
    teams {
        int id PK
        string name
        boolean is_active
    }

    roles ||--o{ users : "assigned to"
    teams ||--o{ users : "member of"
    roles ||--o{ role_permissions : grants
    permissions ||--o{ role_permissions : "granted by"
    users ||--o{ user_permissions : "extra grants"
```

Two permission stores exist. `role_permissions` is the normal path — permissions attached to a role, inherited by every user with that role. `user_permissions` is a flat per-user override table storing permission *names* as strings rather than foreign keys. `requireAuth` reads both and merges them.

### 3.2 Advisories and the product catalogue

An uploaded spreadsheet becomes one `sheets` row and many `sheet_entries` rows. Each entry is the **shared master record** for one advisory — there is exactly one per advisory, read by every team.

```mermaid
erDiagram
    sheets {
        int id PK
        string title
        string file_path
        date month_year
        int uploaded_by FK
        text status
        timestamp distributed_at
    }
    sheet_entries {
        int id PK
        int sheet_id FK
        int product_id FK
        int vendor_id FK
        string product_name
        string oem_vendor
        text cve
        string risk_level
        jsonb sites
        int assigned_to FK
    }
    products {
        int id PK
        string name
        int vendor_id FK
        string version
    }
    vendors {
        int id PK
        string name
    }
    team_products {
        int id PK
        int team_id FK
        int product_id FK
    }
    teams {
        int id PK
        string name
    }
    users {
        int id PK
    }

    users ||--o{ sheets : uploads
    sheets ||--o{ sheet_entries : contains
    vendors ||--o{ products : makes
    products ||--o{ sheet_entries : "matched to"
    vendors ||--o{ sheet_entries : "matched to"
    teams ||--o{ team_products : owns
    products ||--o{ team_products : "owned by"
    users ||--o{ sheet_entries : "claimed by"
```

`team_products` records which team owns which product. It does **not** filter which entries a team sees — every team receives the whole sheet. It is used only to auto-flag `deployed_in_ke = 'Y'` on a team's own response when the advisory affects a product that team owns.

### 3.3 Team submissions

The tables that turn one shared sheet into per-team work. `sheets` and `sheet_entries` appear again here as the link back to the previous group.

```mermaid
erDiagram
    sheets {
        int id PK
        string title
    }
    sheet_entries {
        int id PK
        int sheet_id FK
    }
    teams {
        int id PK
        string name
    }
    team_sheets {
        int id PK
        int sheet_id FK
        int team_id FK
        text status
        timestamp completed_at
    }
    sheet_responses {
        int id PK
        int team_sheet_id FK
        int original_entry_id FK
        string current_status
        string deployed_in_ke
        date implementation_date
        int updated_by FK
    }
    edited_entries_tracking {
        int id PK
        int user_id FK
        int sheet_id FK
        int entry_id FK
        int response_id FK
        int edit_count
    }
    team_sheet_responses {
        int id PK
        int team_sheet_id FK
        text response_data
        int submitted_by FK
    }
    users {
        int id PK
    }

    sheets ||--o{ team_sheets : "distributed as"
    teams ||--o{ team_sheets : "assigned"
    team_sheets ||--o{ sheet_responses : "holds answers"
    sheet_entries ||--o{ sheet_responses : "answered about"
    users ||--o{ sheet_responses : "last edited by"
    team_sheets ||--o{ team_sheet_responses : "legacy blob"
    sheet_entries ||--o{ edited_entries_tracking : "edit recorded for"
    users ||--o{ edited_entries_tracking : "edited by"
```

This is the most important relationship in the system, so stated plainly:

- `team_sheets` is one row per **(sheet × team)** — the assignment, carrying the workflow status (`assigned` → `in_progress` → `completed`).
- `sheet_responses` is one row per **(assignment × advisory entry)** — a team's private answer about one advisory.
- `sheet_responses` has **no** `sheet_id` or `team_id` column of its own. Both are reachable only by joining through `team_sheets`. Every ownership check in the codebase relies on this join.

### 3.4 Notifications, logs and standalone advisories

```mermaid
erDiagram
    notifications {
        int id PK
        int user_id FK
        int admin_id
        int entry_id FK
        string type
        string title
        boolean is_read
        jsonb data
    }
    entry_logs {
        int id PK
        int entry_id FK
        int user_id FK
        string action
        json metadata
    }
    custom_advisories {
        int id PK
        string title
        text exec_summary
        string file_path
        string url
        int view_count
        int download_count
    }
    users {
        int id PK
    }
    sheet_entries {
        int id PK
    }

    users ||--o{ notifications : "addressed to"
    sheet_entries ||--o{ notifications : "about"
    sheet_entries ||--o{ entry_logs : "logged against"
    users ||--o{ entry_logs : "performed by"
```

`custom_advisories` is deliberately standalone — advisories published by an admin directly, with no link to sheets or teams.

Note: `notifications.admin_id` is a plain integer column with **no** foreign key constraint, unlike `notifications.user_id`.

---

## 4. Modules reference

Exact names, no implementation code.

### 4.1 Middleware

#### `middlewares/auth.js`

| Export | Purpose |
|---|---|
| `requireAuth` | Verifies the Bearer JWT (HS256 only), loads the user from the database, rejects inactive/deleted users, and attaches `req.user` with a merged `permissions` array. |
| `auth` | Alias of `requireAuth`, kept because most routers import it under this name. |
| `requireRole(allowedRoles)` | Returns middleware that passes only if `req.user.role` is in the given array. |
| `requireAdmin` | Passes only for the `admin` role. Used for views that span every team. |
| `requirePermission(name)` | Passes if the user holds the named permission. Admins bypass the check. |
| `requireAnyPermission(names)` | Same, but passes if the user holds *any* one of the named permissions. |
| `requireOwnershipOrAdmin()` | Passes if `req.params.id` is the caller's own user id, or the caller is an admin. |

#### `middlewares/teamScope.js`

| Export | Purpose |
|---|---|
| `scopeEntriesToTeam(entries, user)` | Filters an array of rows down to the caller's own team. Admins get the array unchanged; a user with no team gets an empty array. |
| `userOwnsSheet(user, sheetId)` | Resolves true if the caller is an admin or their team has a `team_sheets` assignment for that sheet. |
| `requireTeamSheetAccess(paramName)` | Middleware wrapper around `userOwnsSheet` for routes where the sheet id is in the URL. |
| `requireOwnTeamName(paramName)` | Middleware comparing a team *name* in the URL against the caller's own team, resolved via a database lookup. |
| `loadOwnedResponse(paramName)` | Fetches the `sheet_responses` row named in the URL, scoped to the caller's team, and attaches it as `req.ownedResponse`. 404s if it doesn't exist or belongs to another team. |

#### Other middleware

| Module | Exports | Purpose |
|---|---|---|
| `middlewares/uploadMiddleware.js` | `uploadMiddleware`, `uploadsDir` | Multer single-file upload for spreadsheets. Validates extension and size, sanitises the stored filename, and attaches `req.fileInfo`. |
| `middlewares/rateLimit.js` | `authLimiter`, `apiLimiter` | Two rate limiters: a strict one for login/password routes and a loose one applied to the whole API. |
| `middlewares/generationTeam.js` | `checkGenerationTeam` | Restricts the `/api/generation` routes to members of the Generation team. |

### 4.2 Models

All models except `SheetResponse` extend `BaseModel` and set a static `tableName`.

#### `BaseModel`

Attribute: `tableName` (must be set by each subclass).

| Method | Purpose |
|---|---|
| `findById(id)` | Returns one row by primary key, or undefined. |
| `create(data)` | Inserts a row and returns the created record. |
| `update(id, data)` | Updates a row by id and returns the updated record. |
| `delete(id)` | Deletes a row by id. |
| `findAll()` | Returns every row in the table. |
| `findBy(criteria)` | Returns all rows matching an object of column/value pairs. |
| `findOneBy(criteria)` | Returns the first row matching the criteria. |
| `count()` | Returns the row count as a number. |
| `exists(id)` | Returns true if a row with that id exists. |

#### `User` — table `users`

| Method | Purpose |
|---|---|
| `findByEmail(email)` | Looks up a single user by email address. |
| `findWithRole(userId)` | Returns the user joined with their role name and description. |
| `findAllWithRoles()` | Returns all users with role and team names resolved. |
| `findByTeam(team)` | Returns users belonging to a given team. |
| `findByRoleId(roleId)` | Returns users holding a given role. |
| `getUserPermissions(userId)` | Returns the permission rows granted through the user's role. |
| `hasPermission(userId, permissionName)` | Returns true if the user's role grants the named permission. |

#### `Sheet` — table `sheets`

| Method | Purpose |
|---|---|
| `getAll(page, limit, filters)` | Paginated sheet list with optional month/year/status/title filters; returns rows plus pagination metadata. |
| `getSheetResponsesWithFilters(sheetId, filters)` | Returns every team's responses for a sheet, joined to team, editor and advisory details, with optional filtering. Backs the export. |
| `findByMonth(year, month)` | Intended to find sheets for a calendar month. See [known inconsistencies](#8-known-inconsistencies). |
| `findByTeamAndMonth(teamId, year, month)` | Returns a team's assignment for a given month with its status. |
| `findWithAssignments(sheetId)` | Returns the sheet joined with every team assignment row. |
| `getCurrentMonthSheets()` | Returns sheets for the current calendar month. |
| `getSheetsByStatus(status)` | Returns sheets with the given lifecycle status, newest first. |
| `findAll()` | Returns all sheets ordered by month descending. |

#### `SheetResponse` — table `sheet_responses`

Does not extend `BaseModel`; it defines its own methods because the table is always reached through `team_sheets`.

| Method | Purpose |
|---|---|
| `findAll()` | Returns all response rows, newest first. |
| `findById(id)` | Returns one response row by id. |
| `findByTeamSheetId(teamSheetId)` | Returns every response for one assignment, joined to the advisory's product name. |
| `findByTeamSheetAndEntry(teamSheetId, originalEntryId)` | Returns the single response for one assignment/advisory pair. |
| `findByTeamSheet(sheetId, teamId)` | Returns a team's responses for a sheet, joined to advisory details. |
| `create(responseData)` | Inserts one response row. |
| `update(id, responseData)` | Updates a response, ignoring undefined fields, and refreshes its timestamp. |
| `delete(id)` | Deletes a response row. |
| `initializeTeamResponses(teamSheetId, sheetId)` | Creates one response row per advisory for a new assignment, pre-flagging `deployed_in_ke = 'Y'` for products that team owns. |
| `saveTeamResponse(sheetId, teamId, responses, userId)` | Writes a whole submission as a JSON blob into the legacy `team_sheet_responses` table. |
| `getSheetResponsesSummary(sheetId)` | Returns per-team assignment status and submission metadata for one sheet. |

#### Remaining models

| Model | Table | Methods |
|---|---|---|
| `Role` | `roles` | `findByName`, `findWithPermissions`, `findAllWithPermissions` |
| `Permission` | `permissions` | `findByName`, `findByCategory`, `findByRoleId` |
| `RolePermission` | `role_permissions` | `assignPermissionToRole`, `removePermissionFromRole`, `findByRoleId`, `findByPermissionId` |
| `Team` | `teams` | `findByName`, `findActiveTeams`, `getTeamMembers`, `addMemberToTeam`, `removeMemberFromTeam` |
| `TeamSheet` | `team_sheets` | `assignSheetToTeam`, `updateAssignmentStatus`, `findBySheetId`, `findByTeamId`, `findTeamAssignment`, `getTeamSheetProgress` |
| `Product` | `products` | `findByVendorId`, `searchByName`, `findWithVendor`, `getAllWithVendors`, `findActiveProducts`, `findByCategory` |
| `Vendor` | `vendors` | `findByName`, `findByEmail`, `searchByName` |

### 4.3 Sheet services

`services/SheetService.js` is a facade only — it re-exports the four services below under their original names so existing callers keep working. New code should call the specific service directly.

#### `sheet/SheetCrudService`

| Method | Purpose |
|---|---|
| `getAllSheets()` | Returns every sheet, newest month first. |
| `getSheetById(id)` | Returns one sheet; throws `Sheet not found` if missing. |
| `getSheetWithAssignments(id)` | Returns the sheet joined with all of its team assignments. |
| `createMonthlySheet(sheetData, createdBy, fileInfo)` | The upload orchestrator: validates the month, rejects duplicates, parses the file, saves entries, verifies they landed, rolls the sheet back on failure, then auto-distributes. |
| `updateSheet(id, sheetData)` | Updates sheet metadata; refuses once the sheet has been distributed. |
| `getSheetResponses(sheetId)` | Returns the per-team submission summary for a sheet. |
| `getCurrentMonthSheets()` | Returns sheets belonging to the current month. |
| `getSheetsByStatus(status)` | Returns sheets filtered by lifecycle status. |
| `deleteSheet(id)` | Deletes a sheet and all responses, assignments and entries in one transaction. |
| `getTeamSheetDetails(sheetId, teamId)` | Returns a sheet plus one team's responses. |
| `getAllSheetsWithFilters(page, limit, filters)` | Paginated, filtered sheet listing. |
| `getMonthlySheetSummary(year, month)` | Returns sheets for a month plus counts by status. |

#### `sheet/SheetDistributionService`

| Method | Purpose |
|---|---|
| `distributeSheetToTeams(sheetId, teamIds, distributedBy)` | Creates an assignment per team, seeds each team's response rows, and marks the sheet distributed. Skips teams already assigned. |
| `distributeToAllTeams(sheetId, distributedBy)` | Looks up every active team and delegates to `distributeSheetToTeams`. |
| `getTeamSheets(teamId, status)` | Returns a team's assignments with progress, optionally filtered by status. |
| `startTeamSheet(sheetId, teamId, userId)` | Moves an assignment from `assigned` to `in_progress`. |
| `submitTeamSheet(sheetId, teamId, responses, userId)` | Accepts a full submission in either array or keyed-object form, maps and whitelists the fields, upserts each response, then marks the assignment completed. |

#### `sheet/SheetViewService`

| Method | Purpose |
|---|---|
| `getFilteredSheetData(sheetId, filters)` | Returns a sheet's responses across all teams with filters applied, plus summary counts. |
| `getSheetByTeams(sheetId)` | Returns the sheet with one block of responses per assigned team. |
| `getSheetForTeam(sheetId, teamId)` | Returns the sheet plus one specific team's assignment and responses. |
| `getAllSheetsWithTeamStatus()` | Returns every sheet annotated with per-team status and response counts. Backs the admin Submissions Overview. |
| `getTeamSheetData(sheetId, teamId, showOnlyEdited)` | The main team-editor query. Returns the sheet, the assignment, and every advisory merged with that team's answers; can narrow to only entries the team has edited. Seeds missing response rows on first open. |
| `getAdminLiveView(sheetId)` | Returns all teams' entries and responses for one sheet with per-team completion statistics. |
| `getTeamLiveUpdates(sheetId, teamId, lastUpdateTime)` | Returns responses changed since a timestamp — the polling counterpart to SSE. |
| `getSheetProgressSummary(sheetId)` | Returns per-team and overall completion counts and percentages. |

#### `sheet/SheetExportService`

| Method | Purpose |
|---|---|
| `exportSheetData(sheetId, filters, format)` | Produces an export as JSON or CSV, returning the payload with a filename and content type. |
| `convertToCSV(responses)` | Renders response rows as an 18-column CSV, escaping each cell against spreadsheet formula injection. |

### 4.4 Other services

#### `SheetResponseService`

Owns everything written to `sheet_responses`.

| Method | Purpose |
|---|---|
| `getOwnedResponse(responseId, teamId)` | Fetches a response scoped to a team — the shared ownership check behind every write below. |
| `updateResponseStatus(response, updateData, user)` | Full-field update of one response, with audit log, edit tracking and admin notification. |
| `updateResponseStatusComments(response, updateData, user)` | Narrow update of status, comments and implementation date only. Deliberately still allowed after submission. |
| `saveResponseDraft(response, updateData, user)` | Same field set as `updateResponseStatus`, and moves the assignment to `in_progress` on first save. |
| `completeResponse(response, user, fields)` | Marks one response completed and notifies admins. |
| `completeTeamSheetBulk(sheetId, user, completionNotes)` | Marks every response for a team's assignment completed, and the assignment itself, in one transaction. |
| `unlockTeamSheet(sheetId, teamId, reason, adminUser)` | Reopens a completed assignment back to `in_progress` and notifies the team and other admins. |
| `getMySheets(teamId)` | Returns a team's sheets with total/completed counts. |
| `getTeamProgress(teamId)` | Returns per-team completion percentages and a per-sheet breakdown, for one team or all. |
| `getTeamSheetEntries(sheetId, teamId, userId)` | Returns a team's responses, initialising them if none exist. |
| `updateTeamSheetEntry(responseId, updateData, userId)` | Updates one response after verifying team membership, and notifies admins. |
| `getAllTeamResponses(sheetId)` | Returns the per-team submission summary for a sheet. |
| `getTeamDetailedResponses(sheetId, teamId)` | Returns one team's responses joined to advisory details. |
| `markTeamSheetCompleted(sheetId, teamId, userId)` | Sets an assignment to `completed` after verifying the user belongs to the team. |
| `initializeTeamSheetResponses(sheetId, teamIds, assignedBy)` | Creates assignments where missing and seeds response rows for each team. |

#### `SheetEntryService`

Owns the shared `sheet_entries` master records.

| Method | Purpose |
|---|---|
| `saveSheetEntries(sheetId, processedData)` | Maps parsed spreadsheet rows onto entry columns, matches products/vendors, and bulk-inserts them. |
| `getColumnMapping()` | Returns the spreadsheet-header → database-column mapping used during import. |
| `getSheetEntries(sheetId)` / `getEntriesBySheet(sheetId)` | Return the entries belonging to one sheet. |
| `getAllEntries()` | Returns every entry across all sheets, annotated with team context. |
| `getAllEntriesForAdmin()` | Returns all entries annotated with their sheet's primary team and that team's response status. Backs the All Entries page. |
| `getEntryById(id)` | Returns one entry with sheet details; throws `Entry not found` if missing. |
| `filterEntries(filters)` | Returns entries matching a filter object. |
| `buildFiltersFromQuery(query)` | Converts a request query string into a validated filter object. |
| `applyFilters(query, filters)` | Applies search/status/vendor/pagination/sorting to a Knex query. |
| `getEntryStats()` | Returns aggregate counts used by dashboard tiles. |
| `updateEntry(id, updateData, user)` | Updates a master entry and emits notifications. |
| `deleteEntry(id)` | Deletes one entry. |
| `deleteSheetEntries(sheetId)` | Deletes every entry for one sheet. |
| `deleteAllEntries()` | Destructive: deletes every sheet and entry in the database. |
| `findMatchingProduct(productName, oemVendor)` | Fuzzy-matches an imported product name against the catalogue. |
| `getEntriesByTeam(teamName, filters)` | Returns entries for one team with filtering and pagination. |
| `getAllTeamStats()` | Returns per-team entry and completion counts. |
| `getEntriesForAdminMonitoring(filters)` | Returns entries grouped by team for the admin monitoring view. |
| `getMonthNumber(monthName)` | Converts a month name to its number during import. |

#### `UserService` and `UserManagementService`

Two user services exist. `UserService` backs `/api/users` (self-service and general user CRUD); `UserManagementService` backs `/api/admin/users` (admin console).

`UserService`: `getAllUsers`, `getUserById`, `createUser`, `updateUser`, `deleteUser`, `authenticateUser`, `getUserPermissions`, `hasPermission`, `changeUserStatus`.

`updateUser` takes an `allowPrivilegedFields` option. When false — always the case for self-edits — `role_id` and `team_id` are stripped from the payload, so a user cannot promote themselves.

`UserManagementService`: `createUser`, `getAllUsers`, `updateUser`, `setUserPermissions`, `deleteUser`, `updateUserStatus`, `updateUserPermissions`, `toggleUserStatus`, `getUserPermissions`, `getRoles`, `getAvailablePermissions`, `assignSheetToUsers`, `getTeams`.

#### `TeamService`

`getAllTeams`, `getActiveTeams`, `getTeamById`, `getOperationalTeams`, `getOperationalTeamsFromDB`, `getUsersByTeamName`, `getTeamStatsWithEntries`, `createTeam`, `updateTeam`, `deleteTeam`, `getTeamMembers`, `addMemberToTeam`, `removeMemberFromTeam`, `getTeamProducts`, `setTeamProducts`, `initializeDefaultTeams`.

#### `FileProcessingService`

| Method | Purpose |
|---|---|
| `processSheetFile(filePath, fileExtension)` | Entry point: dispatches to the Excel or CSV parser by extension. |
| `processExcel(filePath)` | Parses an `.xlsx`/`.xls` file into headers and row objects. |
| `processCSV(filePath)` | Parses a `.csv` file into the same shape. |
| `fillMergedCells(dataRows, headers, worksheet, sourceColumnIndex)` | Propagates values from merged Excel cells down into the rows they visually span. |
| `extractTemplateFields(headers)` | Derives form field definitions from the header row. |
| `validateSheetStructure(data)` | Checks that required columns and at least one data row are present; returns validity plus error messages. |
| `generateSampleData()` | Returns a sample dataset used as a fallback template. |

#### `DashboardService`

| Method | Purpose |
|---|---|
| `getStats()` | Returns the full admin dashboard payload: totals, top vendors/products, and breakdowns by risk, status and assignment progress. |
| `getRiskOverview()` | Returns outstanding vulnerable-on-KE counts grouped by risk level. |
| `getAdvisoriesByTeam()` | Returns the same population grouped by team. |
| `getVendorDetails(vendorName)` | Returns one vendor's products with risk and status breakdowns. |

Internally it defines a single "vulnerable and still outstanding" base query that all four methods build on, so every dashboard widget counts the same population.

#### `GenerationService`

`getEntries`, `claimEntry`, `releaseEntry`, `updateProgress`, `markPatched`, `getVulnerabilityGroup` — the Generation team's claim-and-patch workflow over individual entries.

#### `PasswordService`

`changeOwnPassword`, `resetToDefault`, `changeAdminPassword` — all bcrypt-hash the new password; the two "change" methods verify the current password first.

#### `NotificationService`

`createNotification`, `getUserNotifications`, `getAdminNotifications`, `markAsRead`, `markAllAsRead`, `getUnreadCount`, `deleteNotification`. Read and write methods are scoped by owner id.

#### `ReportingService`

`generateMonthlyActiveEntriesReport`, `getPatchingProgressSummary`, `getTeamPerformanceSummary`.

#### `ReminderService`

Exported as functions, not a class. `runReminderCheck({ triggeredBy, dryRun })` is the entry point; it calls `findOverdueSheetAssignments`, `findPatchingOverdueEntries` and `findCompensatoryIncompleteEntries`, groups the results per recipient, and sends one consolidated digest each. Passing `dryRun` evaluates everything and returns a preview without sending.

#### `EmailService`

A class instance. `sendEmail` is the low-level sender; `sendEntryUpdateNotification`, `sendWelcomeNotification`, `sendSheetSubmissionNotification`, `sendSheetUnlockNotification`, `sendTeamAssignmentNotification` and `sendReminderDigest` build and send specific messages. `getRiskLevelColor` maps a risk level to a badge colour.

#### `CISAService`

Scrapes public CISA advisories. `scrapeAdvisories(month, year, options)` fetches a month's advisories; `fetchAdvisoryDetails` and `fetchOldAdvisoryDetails` enrich individual ones (the second handles CISA's older page layout); `calculateRiskLevel(score)` maps a CVSS score to a level; `generateExcelFile` and `generateMonthlyReport` produce the downloadable report; `getMonthName` and `generateFilename` are naming helpers. Results are cached in memory with a TTL.

#### `EditedEntriesTrackingService`

`trackEntryEdit`, `getEditedEntryIds`, `getTeamEditedEntryIds`, `getUserEditStats`, `removeEntryTracking`, `ensureTableExists` — records which advisories a team has actually touched, powering the editor's "edited only" filter.

#### Simple CRUD services

`ProductService`, `VendorService`, `RoleService`, `PermissionService` and `CustomAdvisoryService` are thin wrappers over their tables with the expected `getAll` / `getById` / `create` / `update` / `delete` methods. `RoleService` adds `assignPermissionToRole`, `removePermissionFromRole` and `getRolePermissions`. `CustomAdvisoryService` adds `incrementViewCount` and `incrementDownloadCount`.

### 4.5 Validators and utilities

| Module | Exports | Purpose |
|---|---|---|
| `validators/sheetResponseValidator.js` | `validateResponsePayload`, `filterResponseUpdate`, `RESPONSE_WRITABLE_FIELDS`, `YES_NO_FIELDS`, `MAX_LENGTHS` | The single definition of which response fields are writable and what values they accept. Used by every write path. |
| `utils/auditLogger.js` | `logSheetChange` | Writes a rotating, file-only JSON audit record of who changed which fields on a response. |
| `utils/reminderLogger.js` | `logReminderRun` | Writes a rotating log of each reminder batch and its failures. |
| `utils/spreadsheetSafety.js` | `sanitizeCellValue` | Prefixes cells beginning with `=`, `+`, `-` or `@` so spreadsheet apps treat them as text, not formulas. |
| `utils/htmlEscape.js` | `escapeHtml` | Escapes user-supplied values interpolated into HTML emails. |
| `utils/reminderEmailTemplate.js` | `buildReminderDigest` and helpers | Builds the HTML and plain-text reminder digest. |
| `utils/reminderMatching.js` | `latestTeamResponseSubquery` and shared SQL clauses | The shared "latest response per team/entry" subquery used by reminder queries. |
| `utils/errors.js` | `AppError`, `NotFoundError`, `ForbiddenError`, `ValidationError`, `ConflictError` | Typed errors the central handler maps to status codes. |
| `utils/asyncHandler.js` | `asyncHandler` | Wraps an async route handler so rejected promises reach the error handler. |

---

## 5. Class diagrams

### 5.1 Models

```mermaid
classDiagram
    class BaseModel {
        +String tableName
        +findById(id)
        +create(data)
        +update(id, data)
        +delete(id)
        +findAll()
        +findBy(criteria)
        +findOneBy(criteria)
        +count()
        +exists(id)
    }

    class User {
        +findByEmail(email)
        +findWithRole(userId)
        +findAllWithRoles()
        +getUserPermissions(userId)
        +hasPermission(userId, name)
    }
    class Role {
        +findByName(name)
        +findWithPermissions(roleId)
        +findAllWithPermissions()
    }
    class Permission {
        +findByName(name)
        +findByCategory(category)
        +findByRoleId(roleId)
    }
    class Team {
        +findByName(name)
        +findActiveTeams()
        +getTeamMembers(teamId)
        +addMemberToTeam(userId, teamId)
    }
    class Sheet {
        +getAll(page, limit, filters)
        +getSheetResponsesWithFilters(id, filters)
        +findWithAssignments(sheetId)
        +getSheetsByStatus(status)
    }
    class TeamSheet {
        +assignSheetToTeam(sheetId, teamId, by)
        +updateAssignmentStatus(...)
        +findTeamAssignment(sheetId, teamId)
        +getTeamSheetProgress(teamId)
    }
    class SheetResponse {
        +findByTeamSheet(sheetId, teamId)
        +initializeTeamResponses(tsId, sheetId)
        +update(id, data)
        +getSheetResponsesSummary(sheetId)
    }

    BaseModel <|-- User
    BaseModel <|-- Role
    BaseModel <|-- Permission
    BaseModel <|-- Team
    BaseModel <|-- Sheet
    BaseModel <|-- TeamSheet
    note for SheetResponse "Standalone - does not extend BaseModel"
```

`Product`, `Vendor` and `RolePermission` also extend `BaseModel` and are omitted here for readability; their methods are listed in [section 4.2](#42-models).

### 5.2 Sheet service family

```mermaid
classDiagram
    class SheetService {
        <<facade>>
        re-exports all methods below
    }
    class SheetCrudService {
        +getAllSheets()
        +getSheetById(id)
        +createMonthlySheet(data, by, file)
        +updateSheet(id, data)
        +deleteSheet(id)
        +getMonthlySheetSummary(year, month)
    }
    class SheetDistributionService {
        +distributeSheetToTeams(id, teamIds, by)
        +distributeToAllTeams(id, by)
        +getTeamSheets(teamId, status)
        +startTeamSheet(sheetId, teamId, userId)
        +submitTeamSheet(sheetId, teamId, resp, userId)
    }
    class SheetViewService {
        +getTeamSheetData(sheetId, teamId, editedOnly)
        +getSheetByTeams(sheetId)
        +getAllSheetsWithTeamStatus()
        +getAdminLiveView(sheetId)
        +getSheetProgressSummary(sheetId)
    }
    class SheetExportService {
        +exportSheetData(id, filters, format)
        +convertToCSV(responses)
    }
    class SheetResponseService {
        +getOwnedResponse(responseId, teamId)
        +saveResponseDraft(resp, data, user)
        +completeTeamSheetBulk(sheetId, user, notes)
        +unlockTeamSheet(sheetId, teamId, reason, admin)
        +initializeTeamSheetResponses(...)
    }
    class SheetEntryService {
        +saveSheetEntries(sheetId, data)
        +getAllEntriesForAdmin()
        +filterEntries(filters)
        +updateEntry(id, data, user)
    }

    SheetService ..> SheetCrudService
    SheetService ..> SheetDistributionService
    SheetService ..> SheetViewService
    SheetService ..> SheetExportService
    SheetCrudService ..> SheetEntryService : saves entries
    SheetCrudService ..> SheetDistributionService : auto-distributes
    SheetDistributionService ..> SheetResponseService : seeds responses
    SheetViewService ..> SheetResponseService : seeds on first open
    SheetExportService ..> SheetViewService : reads filtered data
```

### 5.3 Auth and request guarding

```mermaid
classDiagram
    class authMiddleware {
        <<module>>
        +requireAuth(req, res, next)
        +requireRole(roles)
        +requireAdmin(req, res, next)
        +requirePermission(name)
        +requireAnyPermission(names)
        +requireOwnershipOrAdmin()
    }
    class teamScope {
        <<module>>
        +scopeEntriesToTeam(entries, user)
        +userOwnsSheet(user, sheetId)
        +requireTeamSheetAccess(param)
        +requireOwnTeamName(param)
        +loadOwnedResponse(param)
    }
    class rateLimit {
        <<module>>
        +authLimiter
        +apiLimiter
    }
    class uploadMiddleware {
        <<module>>
        +uploadMiddleware(req, res, next)
        +uploadsDir
    }
    class generationTeam {
        <<module>>
        +checkGenerationTeam(req, res, next)
    }
    class UserModel {
        +hasPermission(userId, name)
    }

    authMiddleware ..> UserModel : permission lookup
    teamScope ..> authMiddleware : runs after requireAuth
    generationTeam ..> authMiddleware : runs after requireAuth
```

---

## 6. API reference

All routes are prefixed with `/api`. "Auth" is the guard chain in source order.

Common conventions:
- Authenticated routes expect `Authorization: Bearer <jwt>`.
- Failures return `{ error: string }` or `{ message: string }` with a 4xx/5xx status.
- Where a response is described as a *sheet object*, *entry object* etc., it is the database row for that table — see the [ER diagrams](#3-database-schema-er-diagrams) for the columns.
- A **user object** always means: `id, username, email, first_name, last_name, role_id, team_id, is_active, last_login, created_at, updated_at, role_name, role_description` (password_hash is never included — `User.findWithRole` explicitly excludes it). `/profile` and `/login` add `role` (a copy of `role_name`) and `permissions: string[]`.

### 6.1 Authentication and profile — `/api/users`

| Method | Path | Auth | Request | Response |
|---|---|---|---|---|
| POST | `/login` | none (rate-limited) | `{ email\|username: string, password: string }` | `{ token: string, user: <user object + role + permissions> }` |
| GET | `/profile` | authenticated | — | user object + `role` + `permissions: string[]` |
| PUT | `/profile` | authenticated | `{ username?, email?, first_name?, last_name?, department?, password? }` | updated user object |
| GET | `/` | `manage_users` | — | `user[]` |
| POST | `/` | `manage_users` | `{ username, email, password, first_name, last_name, role_id?, team_id? }` | created user object |
| GET | `/:id` | self or admin | — | user object |
| PUT | `/:id` | self or admin | user fields; `role_id`/`team_id` honoured only for privileged callers | updated user object |
| DELETE | `/:id` | `manage_users` | — | `204 No Content` |
| PATCH | `/:id/status` | `manage_users` | `{ status: string }` | updated user object |
| GET | `/:id/permissions` | self or admin | — | `permission[]` |

### 6.2 Password — `/api/password`

| Method | Path | Auth | Request | Response |
|---|---|---|---|---|
| PUT | `/change` | authenticated (rate-limited) | `{ currentPassword: string, newPassword: string }` (min 6 chars) | `{ message: string }` |
| PUT | `/reset/:userId` | admin | — | `{ message: string, defaultPassword: string }` |
| PUT | `/admin-change` | admin | `{ currentPassword, newPassword }` (min 8 chars) | `{ message: string }` |

### 6.3 Sheets — `/api/sheets`

All routes require authentication (`router.use(auth)`).

| Method | Path | Auth | Request | Response |
|---|---|---|---|---|
| GET | `/` | `read_sheets` | — | `sheet[]` |
| GET | `/team-status-summary` | admin + `read_sheets` | — | `sheet[]` each with `teams[]`, `total_teams_assigned`, `teams_with_responses`, `teams_completed` |
| GET | `/filtered` | `filter_sheet_data` | query: `page`, `limit`, filters | `{ data: sheet[], pagination: { page, limit, total, pages } }` |
| POST | `/` | `create_sheets` + upload | multipart: `sheet_file`, `title`, `month_year` | `{ message, sheet, templateFields, fileProcessed: boolean, totalRows: number }` |
| GET | `/current-month` | `read_sheets` or `fill_sheets` | — | `sheet[]` — see [known inconsistencies](#8-known-inconsistencies) |
| GET | `/status/:status` | `read_sheets` | — | `sheet[]` |
| GET | `/summary/:year/:month` | `read_sheets` | — | `{ year, month, sheets: sheet[], summary: { total_sheets, completed_sheets, in_progress_sheets, distributed_sheets } }` |
| GET | `/my-team` | `fill_sheets` or `read_sheets` | query: `status?` | assignment objects with progress |
| GET | `/:id` | `read_sheets` or `fill_sheets` | — | sheet joined with assignment rows |
| GET | `/:id/filtered-data` | `filter_sheet_data` | query filters | `{ sheet, responses[], summary, filters_applied }` |
| PUT | `/:id` | `update_sheets` | sheet fields | updated sheet object |
| DELETE | `/:id` | `delete_sheets` | — | `{ message, details: { sheetId, deletedEntries, deletedTeamSheets } }` |
| POST | `/:id/distribute` | `distribute_sheets` | `{ team_ids: number[] }` | `{ message, assignments[] }` |
| POST | `/:id/distribute-all` | `distribute_sheets` | — | `{ message, assignments[] }` |
| POST | `/:id/start` | `fill_sheets` | — | `{ message }` |
| POST | `/:id/submit` | `fill_sheets` | `{ responses: object\|array }` | `{ message }` |
| GET | `/:id/responses` | admin + `read_sheets` | — | per-team submission summary rows |
| GET | `/:id/export` | `export_sheet_data` | query: `format=json\|csv`, filters | Sent as a download (`Content-Disposition: attachment`). With `format=csv` the body is raw CSV text; otherwise it is the filtered-data object `{ sheet, responses[], summary, filters_applied }`. |
| GET | `/:id/team-views` | admin + `read_sheets` | — | `{ sheet, team_versions[], total_teams }` |
| GET | `/:id/team/:teamId` | admin + `read_sheets` | — | `{ sheet, team, responses, response_count }` |
| GET | `/:id/team-data/:teamKey` | admin + `read_sheets` | — | team sheet data object |
| GET | `/:id/team-id/:teamId` | `read_sheets` or `fill_sheets`; non-admins restricted to their own team | — | `{ sheet, assignment, assignment_status, entries[], responses[], response_count, entry_count, display_mode }` |
| GET | `/:id/live-view` | admin + `read_sheets` | — | `{ sheet, team_views[], all_entries[], last_activity, view_mode }` |
| GET | `/:id/progress-summary` | admin + `read_sheets` | — | `{ sheet_id, sheet_title, total_entries, total_completed, overall_completion_percentage, team_progress[] }` |
| GET | `/:id/team/:teamId/live-updates` | admin + `read_sheets` | query: `lastUpdateTime?` | `{ updates[], team_sheet_status, last_update_time, update_count }` |

### 6.4 Sheet entries — `/api/sheet-entries`

All routes require authentication. The three list endpoints (`GET /`, `POST /filter`, `GET /filter`) silently filter their results down to the caller's team (admins see everything). The single-entity endpoints (`GET /:id`, `GET /sheet/:sheetId`) instead return `403` if the entry's sheet isn't assigned to the caller's team.

| Method | Path | Auth | Request | Response |
|---|---|---|---|---|
| POST | `/upload` | admin + upload | multipart: `sheet_file`, `month`, `year` | `{ message, sheet, processedCount, totalRows, headers[] }` |
| GET | `/` | authenticated | — | `entry[]` (team-scoped) |
| POST | `/filter` | authenticated | `{ filters: object }` | `{ message, data: entry[], count }` |
| GET | `/stats` | authenticated | — | `{ total_entries, total_sheets, deployed_yes, deployed_no, status_completed, status_in_progress }` — global counts across every team, not scoped to the caller |
| GET | `/filter` | authenticated | query: `deployed_in_ke`, `status`, `team`, `site`, `product_name`, `vendor`, `cve`, `risk_level`, `month`, `year`, `vendor_id`, `product_id` | `entry[]` (team-scoped) |
| GET | `/sheet/:sheetId` | own team or admin | — | `entry[]` |
| PUT | `/:id` | **admin only** | entry fields | `{ message, entry }` |
| DELETE | `/all` | **admin only** | query or body `confirm=DELETE_ALL_ENTRIES` | `{ message, deletedCount, deletedSheets }` |
| DELETE | `/:id` | **admin only** | — | `{ message }` |
| GET | `/:id` | own team or admin | — | `{ message, data: entry }` |

`sheet_entries` rows are the shared master record for an advisory, read by every team — which is why write operations on them are admin-only. Team members record their own answers through `/api/team-responses` instead.

### 6.5 Team responses — `/api/team-responses`

All routes require authentication. Ownership is enforced by team.

| Method | Path | Auth | Request | Response |
|---|---|---|---|---|
| GET | `/sheets/:sheetId/entries` | own team | — | formatted response objects |
| GET | `/sheets/:sheetId/edited-entries` | own team | — | team sheet data, narrowed to edited entries |
| PUT | `/responses/:responseId/status` | owner team | any of `RESPONSE_WRITABLE_FIELDS` | updated response object |
| PUT | `/responses/:responseId/status-comments` | owner team | `{ status?, current_status?, comments?, implementation_date? }` | updated response object |
| PUT | `/responses/:responseId/draft` | owner team | any of `RESPONSE_WRITABLE_FIELDS` | updated response object |
| PUT | `/responses/:responseId/complete` | owner team | `{ comments?, completion_notes?, patch_applied_date? }` | updated response object |
| PUT | `/sheets/:sheetId/complete` | own team | `{ completion_notes? }` | `{ success: true, message }` |
| PUT | `/admin/sheets/:sheetId/teams/:teamId/unlock` | **admin** | `{ reason? }` | `{ message, team_sheet_id, team_name, new_status, unlocked_by, unlock_reason }` |
| GET | `/my-sheets` | own team | — | `{ id, name, description, status, total_entries, completed_entries, is_completed }[]` |
| GET | `/progress/:teamId?` | **admin** | — | `{ team_id, team_name, total_entries, completed_entries, progress_percentage, sheets[], member_count }[]` |

Writable response fields (`RESPONSE_WRITABLE_FIELDS`): `status`, `current_status`, `deployed_in_ke`, `vendor_contact_date`, `patching_est_release_date`, `implementation_date`, `estimated_completion_date`, `vendor_contacted`, `compensatory_controls_provided`, `compensatory_controls_details`, `estimated_time`, `comments`, `sites`.

### 6.6 Teams — `/api/teams`

All routes require authentication.

| Method | Path | Auth | Request | Response |
|---|---|---|---|---|
| GET | `/` | `manage_teams` or `view_teams` | — | `team[]` |
| GET | `/active` | `manage_teams` or `view_teams` | — | `team[]` |
| GET | `/operational` | authenticated | — | Returns `{}` — see [known inconsistencies](#8-known-inconsistencies). |
| GET | `/stats` | `manage_teams` | — | per-team statistics |
| GET | `/:teamName/entries` | own team or admin | query: `search`, `status`, `vendor`, `deployed_in_ke`, `page`, `limit`, `sortBy`, `sortOrder` | `entry[]` |
| GET | `/admin/monitoring` | `manage_teams` | query filters | entries grouped by team name |
| POST | `/` | `manage_teams` | `{ name, description?, is_active? }` | created team object |
| GET | `/:id` | `manage_teams` or `view_teams` | — | team object |
| PUT | `/:id` | `manage_teams` | team fields | updated team object |
| DELETE | `/:id` | `manage_teams` | — | `204 No Content` |
| GET | `/:id/members` | `manage_teams` or `manage_users` | — | `user[]` |
| POST | `/:teamId/members/:userId` | `manage_teams` | — | `{ message }` |
| DELETE | `/members/:userId` | `manage_teams` | — | `{ message }` |
| GET | `/:id/products` | `manage_teams` or `view_teams` | — | `product[]` with vendor names |
| PUT | `/:id/products` | `manage_teams` | `{ productIds: number[] }` | `product[]` |
| POST | `/:id/products` | `manage_teams` | `{ vendorName, productName, version? }` | `{ message, product, products }` |
| POST | `/:id/products/upload` | `manage_teams` + upload | multipart: `sheet_file` | `{ message, importedCount, matchedCount, alreadyAssignedCount, skippedRows, totalRows, products }` |
| PUT | `/:id/products/:productId` | `manage_teams` | product fields | updated product object |
| DELETE | `/:id/products/:productId` | `manage_teams` | — | `{ message }` |

### 6.7 Admin console — `/api/admin`

Whole router requires authentication **and** the `admin` role.

| Method | Path | Request | Response |
|---|---|---|---|
| PUT | `/users/:id/permissions` | `{ permissions: string[] }` | `{ message }` |
| PATCH | `/users/:id/team` | `{ team: string }` (team name) | `{ message, user }` |
| GET | `/teams/stats` | — | per-team statistics |
| POST | `/reminders/run` | `{ dryRun?: boolean }` | `{ success: true, summary }` |
| POST | `/sheets/:id/push` | `{ teamId: number }` | `{ message, assignment }` |
| POST | `/sheets/:sheetId/assign-to-users` | `{ userIds: number[] }` | `{ message, result }` |
| POST | `/generate-cisa-report` | `{ month: number, year: number }` | `.xlsx` file download |
| POST | `/preview-cisa-advisories` | `{ month, year, page?, pageSize? }` | `{ month, year, count, totalFound, page, pageSize, totalPages, advisories[] }` |
| GET | `/team-sheets` | — | sheets with per-team status |
| GET | `/team-sheets/:id/:teamKey` | — | team sheet data object |
| GET | `/all-entries` | — | `{ success: true, entries[], count }` |

### 6.8 Admin user management — `/api/admin/users`

Mounted **before** `/api/admin`, so these paths are handled here.

| Method | Path | Auth | Request | Response |
|---|---|---|---|---|
| GET | `/` | `admin` or `manager` | — | `user[]` |
| POST | `/` | `create_users` | user fields | created user object |
| PUT | `/:id` | `edit_users` | user fields | updated user object |
| DELETE | `/:id` | `admin` | — | `{ success: true, message }` — refuses self-deletion |
| PATCH | `/:id/status` | `edit_users` | `{ isActive: boolean }` | updated user object — refuses self-deactivation |
| GET | `/:id/permissions` | `admin` or `manager` | — | `permission[]` |
| GET | `/roles` | `admin` or `manager` | — | `role[]` |
| GET | `/permissions` | `admin` or `manager` | — | `permission[]` |
| GET | `/teams` | `admin` or `manager` | — | `team[]` |

### 6.9 Dashboard and reports

| Method | Path | Auth | Response |
|---|---|---|---|
| GET | `/api/dashboard/stats` | admin | `{ summary: { totalVendors, totalProducts, totalEntries, totalSheets }, vendors: { total, top[] }, products: { total, top[] }, risks[], statuses[], sheets[], teamSheetProgress[] }` |
| GET | `/api/dashboard/risk-overview` | admin | `{ level: string, count: number }[]` |
| GET | `/api/dashboard/advisories-by-team` | admin | `{ teamId, teamName, count }[]` |
| GET | `/api/dashboard/vendors/:vendorName` | admin | `{ vendor, totalEntries, products[] }` |
| GET | `/api/reports/monthly` | admin | `{ success, message, data }` |
| GET | `/api/reports/patching-progress` | admin | `{ success, message, data }` |
| GET | `/api/reports/team-performance` | admin | `{ success, message, data }` |
| GET | `/api/reports/dashboard-stats` | admin | `{ success, message, data: { patching_summary, team_performance, last_updated } }` |

### 6.10 Notifications — `/api/notifications`

All routes require authentication; results are scoped to the caller.

| Method | Path | Request | Response |
|---|---|---|---|
| GET | `/` | query: `limit?` | `notification[]` |
| GET | `/unread-count` | — | `{ count: number }` |
| PUT | `/:id/read` | — | `{ message }` |
| PUT | `/read-all` | — | `{ message }` |
| POST | `/check-patching-reminders` | — | `{ message, notifications[], unreadCount, checked }` |
| DELETE | `/:id` | — | `{ message }` |

### 6.11 Generation workflow — `/api/generation`

All routes require authentication **and** membership of the Generation team.

| Method | Path | Request | Response |
|---|---|---|---|
| GET | `/entries` | query: `view_mode`, `site`, `status` | `entry[]` with `assigned_to_name` and resolved vendor |
| POST | `/entries/:entryId/claim` | — | `{ message, entry_id, assigned_to }` |
| POST | `/entries/:entryId/release` | — | `{ message, entry_id }` |
| PUT | `/entries/:entryId/progress` | `{ progress_status?, progress_notes?, estimated_completion_date?, patching_est_release_date?, patching_status? }` | `{ message, entry_id, updates }` |
| POST | `/entries/:entryId/mark-patched` | `{ patch_notes?, patch_version?, patch_date? }` | `{ message, entry_id }` |
| GET | `/vulnerabilities/:vulnerabilityId/group` | — | `{ vulnerability, total_instances, sites, entries_by_site, all_entries[] }` |

Claiming always assigns the entry to the calling user; a client-supplied user id is ignored.

### 6.12 Custom advisories — `/api/custom-advisories`

Reads are open to any authenticated user; writes require admin.

| Method | Path | Auth | Request | Response |
|---|---|---|---|---|
| GET | `/` | authenticated | — | `advisory[]` |
| GET | `/:id` | authenticated | — | advisory object |
| POST | `/:id/track-view` | authenticated | — | `{ success: true, view_count: number }` |
| GET | `/:id/download` | authenticated | — | file download, or redirect to `url`. If the advisory has neither, `{ message, advisory }`. |
| POST | `/` | admin + upload | multipart: `title`, `exec_summary`, `file?`, `url?`, `affected_products?` | `201` with the created advisory object |
| PUT | `/:id` | admin + upload | same fields | updated advisory object |
| DELETE | `/:id` | admin | — | `{ message }` |

### 6.13 Catalogue and RBAC administration

All four routers follow the same pattern: `GET` returns the row(s), `POST` returns `201` with the created row, `PUT` returns the updated row, `DELETE` returns `204 No Content`.

| Method | Path | Auth | Response |
|---|---|---|---|
| GET | `/api/products`, `/active`, `/search`, `/:id`, `/vendor/:vendorId`, `/category/:category` | authenticated | `product[]` or product object |
| POST | `/api/products` | `manage_products` | `201` + product object |
| PUT | `/api/products/:id` | `manage_products` | product object |
| DELETE | `/api/products/:id` | `manage_products` | `204 No Content` |
| GET | `/api/vendors`, `/active`, `/search`, `/:id` | authenticated | `vendor[]` or vendor object |
| POST | `/api/vendors` | `manage_vendors` | `201` + vendor object |
| PUT | `/api/vendors/:id` | `manage_vendors` | vendor object |
| DELETE | `/api/vendors/:id` | `manage_vendors` | `204 No Content` |
| GET | `/api/roles`, `/:id`, `/:id/permissions` | `manage_roles` (router-wide) | `role[]` or role object |
| POST | `/api/roles` | `manage_roles` | `201` + role object |
| PUT | `/api/roles/:id` | `manage_roles` | role object |
| DELETE | `/api/roles/:id` | `manage_roles` | `204 No Content` |
| POST | `/api/roles/:roleId/permissions/:permissionId` | `manage_roles` | `201` + assignment result |
| DELETE | `/api/roles/:roleId/permissions/:permissionId` | `manage_roles` | `204 No Content` |
| GET | `/api/permissions`, `/:id`, `/category/:category` | `manage_permissions` (router-wide) | `permission[]` or permission object |
| POST | `/api/permissions` | `manage_permissions` | `201` + permission object |
| PUT | `/api/permissions/:id` | `manage_permissions` | permission object |
| DELETE | `/api/permissions/:id` | `manage_permissions` | `204 No Content` |

### 6.14 Live updates and health

| Method | Path | Auth | Notes |
|---|---|---|---|
| GET | `/api/sse/subscribe` | JWT in `?token=` query parameter | Opens a `text/event-stream`. Sends a `connected` event, then a `heartbeat` every 30 seconds, plus update events. Only one connection per user is kept; older ones are closed. |
| GET | `/health` | none | `{ status: "OK", message: string }` |

---

## 7. Sequence diagrams

### 7.1 Login

```mermaid
sequenceDiagram
    actor User
    participant FE as Frontend
    participant RL as authLimiter
    participant Ctrl as userController.login
    participant Svc as UserService
    participant DB as PostgreSQL

    User->>FE: enters email + password
    FE->>RL: POST /api/users/login
    alt too many attempts from this IP
        RL-->>FE: 429 Too Many Requests
    else within limit
        RL->>Ctrl: forward request
        Ctrl->>Ctrl: check both fields present
        Ctrl->>Svc: authenticateUser(emailOrUsername, password)
        Svc->>DB: SELECT user by email/username
        DB-->>Svc: user row (incl. password_hash)
        Svc->>Svc: bcrypt.compare(password, password_hash)
        alt no match or inactive account
            Svc-->>Ctrl: throw Invalid credentials
            Ctrl-->>FE: 401 { error }
        else match
            Svc->>DB: load role + permissions
            Svc->>Svc: sign JWT (HS256, 24h)
            Svc-->>Ctrl: { token, user }
            Ctrl-->>FE: 200 { token, user }
            FE->>FE: store token + user in localStorage
        end
    end
```

### 7.2 Sheet upload and distribution

One request does the whole chain: parse, save, verify, distribute, and seed every team's blank answers.

```mermaid
sequenceDiagram
    actor Admin
    participant FE as Frontend
    participant MW as uploadMiddleware
    participant Ctrl as sheetEntryController
    participant Crud as SheetCrudService
    participant FPS as FileProcessingService
    participant SES as SheetEntryService
    participant Dist as SheetDistributionService
    participant SRS as SheetResponseService
    participant DB as PostgreSQL

    Admin->>FE: choose file + month/year
    FE->>MW: POST /api/sheet-entries/upload (multipart)
    MW->>MW: validate extension + size
    alt rejected
        MW-->>FE: 400 { error }
    else accepted
        MW->>MW: write to uploads/YYYY-MM/
        MW->>Ctrl: req.file
        Ctrl->>Ctrl: reject non-admin callers
        Ctrl->>Crud: createMonthlySheet(data, userId, fileInfo)
        Crud->>DB: does a sheet exist for this month?
        alt duplicate month
            Crud-->>Ctrl: throw already exists
            Ctrl-->>FE: 409 { message }
        else new month
            Crud->>FPS: processSheetFile(path, ext)
            FPS-->>Crud: { headers, rows }
            Crud->>FPS: validateSheetStructure(data)
            alt invalid structure
                Crud-->>Ctrl: throw File validation failed
                Ctrl-->>FE: 400 { message, error }
            else valid
                Crud->>DB: INSERT sheet (status draft)
                Crud->>SES: saveSheetEntries(sheetId, data)
                SES->>DB: match products/vendors, bulk INSERT entries
                Crud->>DB: verify entries actually landed
                alt zero entries saved
                    Crud->>DB: DELETE the sheet (rollback)
                    Crud-->>Ctrl: throw Failed to save entries
                    Ctrl-->>FE: 400 { message, error }
                else entries present
                    Crud->>Dist: distributeToAllTeams(sheetId, userId)
                    Dist->>DB: SELECT active teams
                    loop for each team
                        Dist->>DB: INSERT team_sheets (status assigned)
                        Dist->>SRS: initializeTeamSheetResponses(sheetId, [teamId])
                        SRS->>DB: INSERT one sheet_response per entry
                        Note over SRS,DB: deployed_in_ke pre-set to 'Y'<br/>for products this team owns
                    end
                    Dist->>DB: UPDATE sheet status = distributed
                    Crud-->>Ctrl: { sheet, fileData }
                    Ctrl-->>FE: 200 { message, sheet, totalRows, headers }
                end
            end
        end
    end
```

### 7.3 SSE live updates

```mermaid
sequenceDiagram
    actor Member as Team member
    actor Admin
    participant SSE as routes/sse.js
    participant Reg as sseClients Map
    participant API as PUT /api/sheet-entries/:id
    participant Svc as SheetEntryService
    participant DB as PostgreSQL

    Admin->>SSE: EventSource GET /api/sse/subscribe?token=JWT
    SSE->>SSE: jwt.verify (HS256 only)
    SSE->>DB: re-load user by id
    alt token invalid, user missing or inactive
        SSE-->>Admin: 401 { message }
    else valid
        SSE->>Reg: close any existing connection for this user
        SSE->>Reg: register { response, userId, userRole, teamId }
        SSE-->>Admin: event: connected
        loop every 30s
            SSE-->>Admin: event: heartbeat
        end
    end

    Note over Member,API: later, an entry is edited
    Member->>API: PUT /api/sheet-entries/:id
    API->>Svc: updateEntry(...)
    Svc->>DB: UPDATE sheet_entries
    API->>Reg: broadcastToAdmins(data)
    Reg->>Reg: for each open connection
    alt connection belongs to an admin
        Reg-->>Admin: data: { type, data, timestamp }
    else team member
        Note over Reg: skipped (see note below)
    end

    Admin->>SSE: closes tab
    SSE->>Reg: delete connection, clear heartbeat
```

`broadcastToAdmins(data, eventType, targetTeamId)` *can* scope an event to one team's connections — but both real callers (`sheetEntryController.updateEntry`, `SheetEntryService.updateEntry`) call it without a `targetTeamId`, so in the running app every broadcast reaches admins only. Team members never receive a live SSE push today; their UI relies on polling instead (`GET /api/sheets/:id/team/:teamId/live-updates`).

---

## 8. Known inconsistencies

Documented honestly rather than smoothed over. None of these are hypothetical — each was observed in the source or by calling the running API.

| Area | Issue |
|---|---|
| `GET /api/sheets/current-month` | Returns **500**. `Sheet.getCurrentMonthSheets()` calls `findByMonth(year, month)`, which filters on `sheets.year` and `sheets.month` — columns that do not exist. The table stores a single `month_year` date column instead. |
| `GET /api/teams/operational` | Returns `{}` instead of a team list. The route handler calls `TeamService.getOperationalTeams()` — an `async` method — without `await`, so the unresolved Promise is what gets serialised. Confirmed by calling the running API. |
| `manager` role | `routes/userManagement.js` guards nine routes with `requireRole(['admin', 'manager'])`, but no `manager` role is seeded or created anywhere. In practice those routes are admin-only. |
| Two permission stores | `role_permissions` (normalised, by role) and `user_permissions` (flat strings, per user) both exist. `requireAuth` merges them, but only `role_permissions` is populated by the seeds. |
| Legacy columns on `sheet_entries` | `team`, `assigned_team`, `distribution_site` and `site` predate the current model. Team ownership now lives in `team_sheets`, and sites in the `sites` JSONB column. The legacy columns are still written by some import paths but are not the source of truth. |
| `team_sheet_responses` | Stores a whole submission as a JSON blob. Only `SheetResponse.saveTeamResponse` and `getSheetResponsesSummary` touch it; the live workflow uses `sheet_responses` instead. |
| `notifications.admin_id` | A plain integer with no foreign key, unlike `notifications.user_id` which is properly constrained. |
| SSE team scoping unused | `broadcastToAdmins()` supports a `targetTeamId` argument to scope an event to one team's connections, but neither real caller passes one, so every live update reaches admins only — team members never get a push and rely on polling instead. |
| Verbose errors | Several controllers return the raw `error.message` to the client, which can include Postgres driver text (for example when a non-numeric value is passed where an integer id is expected). Authenticated-only, but it reveals query and schema shape. |
| `xlsx` dependency | Pinned at `0.18.5`, which carries published prototype-pollution and ReDoS advisories with no fix available on the npm registry. Uploads are admin-only, which limits exposure. |
| Duplicate migration names | Several migrations in `backend/migrations/` share a base filename under different date prefixes (for example two `create_custom_advisories` files). The chain runs green on a fresh database, but the duplicates make history hard to read. |
