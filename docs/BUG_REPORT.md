**Fixed** — reconciled by BUG-008 work |**Won't fix** — harmless dead branch, removing risks touching working routes |**Fixed** |**Fixed** |**Fixed** |**Fixed** |**Fixed** |**Needs decision** — derived vs stored |**Partial** — API validation added; column widths still differ |**Fixed** |**Fixed** — needs migration on main |**Fixed** — needs migration on main |**Fixed** |**Fixed** |**Fixed** |**Fixed** |**Fixed** |**Fixed** — needs migration on main |**Fixed** |**Fixed** |# BUG_REPORT.md — Advisory Tracker

Sorted worst first. Every bug was reproduced against the running app (backend :3000, frontend :3001) on the live dev DB. Evidence is actual output, not paraphrase.

**Totals: 5 Critical · 7 High · 8 Medium · 6 Low + 1 found while fixing = 27 bugs.**

**Phase 5 final: 24 of 29 Fixed. 1 Partial, 1 Needs decision, 1 Won't fix, 1 blocked on your credential rotation (BUG-004). Two further bugs (BUG-028, BUG-029) were found while verifying fixes.**

> ⚠️ **Two fixes require a migration on your main database.** BUG-001 and BUG-002 are fixed in code and verified end-to-end on a scratch database, but the columns do not yet exist in `advisory_tracker`. Run `npm run migrate` (adds `20260804_001` and `20260804_002`) to activate them. Every operation is `hasColumn`-guarded and idempotent. Until then, submit and generation-claim continue to fail on main exactly as before.

| ID | Severity | Area | Title | Status |
|---|---|---|---|---|
| BUG-001 | Critical | Sheets | Sheet submit is impossible — columns don't exist | **Fixed** — needs migration on main |
| BUG-002 | Critical | Sheets | Generation workflow entirely dead — 0-byte migration | **Fixed** — needs migration on main |
| BUG-003 | Critical | Database | Fresh-database setup impossible — migrations fail | **Fixed** |
| BUG-004 | Critical | Security | Live JWT secret + SMTP password committed to git | **Needs decision** — files removed; rotation is yours |
| BUG-005 | Critical | Security | Any team member can overwrite the shared advisory record | **Fixed** |
| BUG-027 | Critical | Sheets | Submit reports success but never completes the assignment | **Fixed** — found while verifying BUG-001 |
| BUG-006 | High | Security | `read_sheets` exposes every team's data to team members | Open |
| BUG-007 | High | Security | SSE accepts forged / revoked tokens | Open |
| BUG-008 | High | Auth | Dual RBAC — team_lead denied all its granted permissions | Open |
| BUG-009 | High | Database | No server-side validation on team response fields | Open |
| BUG-010 | High | Security | Stack traces and raw SQL returned to the client | Open |
| BUG-011 | High | Sheets | Sheet export 500s for the role that has the permission | Open |
| BUG-012 | High | Notifications | SSE broadcasts one team's data to every connected client | Open |
| BUG-013 | Medium | Backend | Validation failures return 500 instead of 400 | Open |
| BUG-014 | Medium | Database | Missing indexes on the two hottest lookups | Open |
| BUG-015 | Medium | Database | 25 orphan notifications reference deleted users | Open |
| BUG-016 | Medium | Frontend | Non-admin hitting an admin route gets a blank page | Open |
| BUG-017 | Medium | Database | `sheet_responses` schema diverges from `sheet_entries` | Open |
| BUG-018 | Medium | Sheets | `sheets.status` never advances past `distributed` | Open |
| BUG-019 | Medium | Sheets | `DELETE /sheet-entries/all` has no confirmation step | Open |
| BUG-020 | Medium | Security | `backend/.gitignore` is UTF-16 — git ignores it | **Fixed** |
| BUG-021 | Low | Frontend | Sheet editor overflows horizontally at 320px | Open |
| BUG-022 | Low | Frontend | CRA proxy nested under `options` — dead config | Open |
| BUG-023 | Low | Frontend | Three 0-byte orphan files | Open |
| BUG-024 | Low | Backend | bcrypt pinned differently in root vs backend | Open |
| BUG-025 | Low | Auth | `manager` role referenced but never created | Open |
| BUG-026 | Low | Auth | 13 of 22 seeded permissions are never checked | Open |

---

### BUG-001 — Sheet submit is impossible; the columns it writes do not exist
Severity: **Critical**
Area: Sheets
Test case: TC-105, TC-105b, TC-106, TC-107

Steps to reproduce:
1. Log in as a team member (user 71, team 58).
2. `POST /api/sheets/168/start` → 200, `team_sheets.status` becomes `in_progress`.
3. Save a draft → 200, persists correctly.
4. `PUT /api/team-responses/sheets/168/complete`.

Expected: 200, `team_sheets.status` → `completed`.

Actual: 500.
```json
{"error":"update \"sheet_responses\" set \"status\" = $1, \"completion_notes\" = $2,
 \"patch_applied_date\" = $3, \"updated_at\" = $4 where \"team_sheet_id\" = $5
 - column \"completion_notes\" of relation \"sheet_responses\" does not exist"}
```

Evidence: `sheet_responses` actual columns are `id, team_sheet_id, original_entry_id, status, current_status, deployed_in_ke, vendor_contact_date, patching_est_release_date, implementation_date, estimated_completion_date, vendor_contacted, compensatory_controls_provided, compensatory_controls_details, estimated_time, comments, updated_by, created_at, updated_at, site, sites`. Neither `completion_notes` nor `patch_applied_date` appears in any migration.

Corroboration that this has **never** worked: across 49 `team_sheets` rows of production-shaped data — `assigned` 44, `in_progress` 5, `completed` **0**, and `completed_at IS NOT NULL` count **0**.

Root cause: `backend/src/routes/team-responses.js` references `completion_notes` / `patch_applied_date` at lines 40, 41, 507, 542, 543, 565, 566, 585. The migration that would have created them was never written. Both `PUT /responses/:responseId/complete` (:504) and `PUT /sheets/:sheetId/complete` (:582) are affected.

Knock-on: `PUT /admin/sheets/:sheetId/teams/:teamId/unlock` correctly returns `400 "Can only unlock completed sheets"` — but no sheet can ever reach `completed`, so the unlock feature is unreachable, and edit-after-submit cannot be tested or enforced.

Suggested fix: add a migration creating `completion_notes` (text, nullable) and `patch_applied_date` (date, nullable) on `sheet_responses`. Then re-test the full submit → unlock → re-edit chain.

---

### BUG-002 — Generation team workflow is entirely non-functional
Severity: **Critical**
Area: Sheets
Test case: TC-132 – TC-138

Steps to reproduce:
1. Obtain a token for a user on the Generation team (team 57).
2. `GET /api/generation/entries` → 200, returns entries (read path works).
3. `POST /api/generation/entries/13825/claim`.

Expected: 200, entry claimed.

Actual: 400.
```json
{"error":"update \"sheet_entries\" set \"assigned_to\" = $1, \"assigned_at\" = $2,
 \"progress_status\" = $3, \"last_updated\" = $4 where \"id\" = $5
 - column \"assigned_at\" of relation \"sheet_entries\" does not exist"}
```

Evidence: of the columns `routes/generation.js` writes, only `assigned_to` exists.
```
assigned_at MISSING · progress_status MISSING · progress_notes MISSING
patching_status MISSING · claimed_by MISSING · claimed_at MISSING
patched_at MISSING · vulnerability_id MISSING
```

Root cause: `backend/migrations/20250801_add_generation_workflow_support.js` is **0 bytes**. It was meant to add these columns; it adds nothing. All six write endpoints (`claim`, `release`, `progress`, `mark-patched`, and the vulnerability-group route) are dead.

Note: this also makes the claim/release **race condition untestable** — TC-133 fired two simultaneous claims and *both* failed with the SQL error above. There is no concurrency behaviour to assess until the schema exists.

Suggested fix: write the migration body to add the eight missing columns with appropriate types and an index on `assigned_to`. Then re-run TC-132–TC-138 including the race.

---

### BUG-003 — A fresh database cannot be built; `npm run migrate` fails
Severity: **Critical**
Area: Database
Test case: TC (Phase 2, Lead B)

Steps to reproduce:
1. `createdb advisory_tracker_scratch`
2. `npx knex migrate:latest --knexfile src/config/knexfile.js`

Expected: full schema created.

Actual, failure 1:
```
migration failed with error: Invalid migration:
  20250801_add_generation_workflow_support.js must have both an up and down function
```
Knex validates the whole batch up front, so **nothing runs at all** — the scratch DB was left with only `knex_migrations` and `knex_migrations_lock`.

Actual, failure 2 — after stubbing only that file in a throwaway copy:
```
migration file "20241220_001_refactor_sheet_responses.js" failed
alter table "sheet_responses" drop column "product_name"
  - column "product_name" of relation "sheet_responses" does not exist
```
A second, independent breakage.

Evidence: 43 migrations, 1 of 0 bytes, 17 under 400 bytes, 4 duplicated numeric prefixes (`20241219_003/004/005/006`), and an orphan second folder `backend/src/config/migrations/` holding 2 files the configured directory never loads.

Root cause: the migration history was edited by hand over time and never re-validated end to end. The app only runs on machines whose DB grew incrementally.

Impact: no new developer onboarding, no CI database, no disaster recovery, no reproducible staging. For a utility this is an audit and continuity problem, not just developer friction.

Suggested fix: (a) write the 0-byte migration body, (b) make `20241220_001` idempotent (guard the `dropColumn` with `hasColumn`), (c) re-run to green on a scratch DB, (d) delete the orphan `src/config/migrations/` folder. Then diff the resulting schema against `dump.sql`.

---

### BUG-004 — The live JWT secret and a working SMTP password are committed to git
Severity: **Critical**
Area: Security
Test case: TC-034 (Phase 2, Lead L)

Steps to reproduce:
1. `git ls-files --error-unmatch backend-env.txt` → tracked.
2. Read `JWT_SECRET` from it.
3. Sign a token: `jwt.sign({userId:999999, role:'admin'}, <that secret>)`.
4. `GET /api/sse/subscribe?token=<forged>` → **200 OK**, live admin event stream.

Expected: repository contains no production credentials.

Actual: `backend-env.txt` and `frontend-env.txt` are tracked and contain:
- `JWT_SECRET=advisory_tracker_super_secret_jwt_key_for_development_2025` — **byte-identical to `backend/.env:9`, the secret the app is actually running on**
- `DB_PASSWORD=123`
- `EMAIL_PASSWORD=ogxsjpkgmoqenavd` — a live 16-character Gmail app password
- `SESSION_SECRET=...`

Evidence: I used exactly this secret to mint the `role:admin` token accepted in step 4, and to mint the team_lead token used throughout authorisation testing.

Root cause: `.env` is correctly gitignored, but plaintext `.txt` copies were committed alongside it, bypassing the ignore rule. Compounded by BUG-020 (`backend/.gitignore` is UTF-16 and inert).

Impact: **anyone with repository read access has permanent admin on this system** and can read the notification mailbox. Rotation alone is insufficient — the secrets are in git history.

Suggested fix: rotate `JWT_SECRET`, the DB password, and the Gmail app password immediately; delete both `*-env.txt` files; add `*-env.txt` to `.gitignore`; purge from history (`git filter-repo`) and force-push if the remote is shared. Note that rotating `JWT_SECRET` invalidates all live sessions — schedule it.

*Correction to the original lead:* `backend/.env` itself is **not** tracked. The leak is via the `.txt` copies.

---

### BUG-005 — Any team member can overwrite the shared master advisory record
Severity: **Critical**
Area: Security / Database
Test case: TC-026

Steps to reproduce:
1. Log in as team_member (user 71, team 58 — Cyber Security).
2. `PUT /api/sheet-entries/13324` with `{"product_name":"QA-PROBE-OVERWRITTEN"}`.

Expected: 403 — a team member may edit only their own team's response, never the shared source record.

Actual: 200 `{"message":"Entry updated successfully"}`; DB row confirmed changed. *(Reverted to `Autopilot`.)*

Evidence:
```
PUT /api/sheet-entries/13324 as team_member -> 200
DB after: {"id":13324,"product_name":"QA-PROBE-OVERWRITTEN"}
```

Root cause: `routes/sheetEntries.js:316-333` checks only *"is this entry's sheet assigned to my team?"*. Because every sheet is distributed to every team, that check always passes. It never verifies row ownership — `sheet_entries` rows are not team-scoped at all; they are the single shared advisory record read by all 7 teams and by the admin All-Entries view.

Impact: a team member can rewrite `product_name`, `cve`, `risk_level` or `source` on an advisory **for every team simultaneously**. In a utility tracking security patches, someone could downgrade a Critical advisory's risk level org-wide, and there is no audit trail on this table. Accidental damage is at least as likely as malicious.

Suggested fix: restrict `PUT /api/sheet-entries/:id` to admin. Team edits already have a correct, separate path (`PUT /team-responses/responses/:id/draft`), which writes to the per-team `sheet_responses` row and is properly scoped. Note the frontend never calls the `sheet-entries` variant — `sheetService.updateEntry` is dead code — so restricting it should break nothing.

---

### BUG-006 — `read_sheets` exposes every team's data to any team member
Severity: **High**
Area: Security
Test case: TC-021, TC-022, TC-023, TC-024

Steps to reproduce: as team_member (team 58), call each endpoint.

Expected: 403, or data scoped to team 58.

Actual:
```
GET /api/sheets/191/live-view          -> 200, 400,349 bytes
   teams exposed: Distribution, Transmission, Generation,
                  Cyber Security, Networking, IT, SCADA/OT
GET /api/sheets/191/responses          -> 200  (all teams' responses)
GET /api/sheets/191/team/55            -> 200  (another team's view)
GET /api/sheets/191/team/55/live-updates -> 200
GET /api/sheets/191/team-views         -> 200
GET /api/sheets/191/progress-summary   -> 200
GET /api/sheet-entries/                -> 200, 2254 rows, entirely unscoped
```

Root cause: `seeds/001_default_roles_permissions.js:88` grants `read_sheets` to `team_member`. `routes/sheets.js` then uses `read_sheets` to guard 12 admin-intended endpoints, none of which apply an inline team filter.

Telling inconsistency: `/sheets/191/team-id/55` correctly returns **403** while `/sheets/191/team/55` — near-identical purpose — returns **200**. Two endpoints for the same job, one guarded.

Impact: every team can read every other team's patching posture — which systems are unpatched, for how long, and what compensating controls are in place. That is a sensitive internal map of the utility's weak points.

Suggested fix: introduce a distinct permission (e.g. `read_all_teams`) for the cross-team endpoints and grant it to admin only, leaving `read_sheets` for own-team reads; **or** add an inline team filter to each. Also scope `GET /sheet-entries/`, `/filter`, `/stats` to the caller's team for non-admins.

---

### BUG-007 — SSE accepts forged and revoked tokens
Severity: **High**
Area: Security
Test case: TC-034

Steps to reproduce:
1. Mint a token for a **nonexistent** user id with `role:admin`, signed with the leaked secret.
2. `GET /api/sheets/` with it → **401** (correct — `auth.js` does a DB lookup).
3. `GET /api/sse/subscribe?token=<same token>` → **200 OK**, stream opens.

Expected: 401 in both cases.

Actual:
```
--- normal auth middleware (DB lookup) ---   GET /api/sheets/ -> 401
--- SSE endpoint (no DB lookup)      ---   HTTP/1.1 200 OK
                                            Access-Control-Allow-Origin: *
```

Root cause: `routes/sse.js:23-24` calls `jwt.verify` and then trusts the decoded payload directly (`const user = decoded`) with no `users` table lookup. It also bypasses the shared `auth` middleware entirely.

Three compounding issues in the same file:
- token in query string (`:15`) — morgan logs full URLs, so tokens land in access logs
- `Access-Control-Allow-Origin: '*'` (`:34`) — contradicts the correct CORS policy in `app.js`, which I verified refuses `evil.test`
- no DB re-check — a deactivated or deleted user keeps streaming until the 24h token expires

Suggested fix: reuse the `auth` middleware (accepting the token from either header or query), re-fetch the user and check `is_active`, and drop the wildcard CORS header so `app.js`'s policy applies.

---

### BUG-008 — Two RBAC systems; team_lead is denied every permission it is granted
Severity: **High**
Area: Auth
Test case: TC-029, TC-030, TC-031

Steps to reproduce: with a team_lead token (user 87), call routes whose permission the seed grants that role.

Expected: 200.

Actual:
```
GET /teams/            (team_lead HAS read_teams)         -> 403
GET /teams/58/members  (HAS manage_team_members)          -> 403
GET /users/            (HAS read_users)                   -> 403
PUT /teams/58          (HAS update_teams)                 -> 403
--- but on routes guarded by the other middleware ---
GET /sheets/filtered   (HAS filter_sheet_data)            -> 200
```

Evidence — live DB:
```
permissions:       22 rows
role_permissions:  admin 22 | team_lead 9 | team_member 4
user_permissions:  0 rows      <-- empty
```

Root cause: two disjoint permission stores.
- `middlewares/auth.js:27-31` reads the **`user_permissions`** table, which is empty, so `req.user.permissions` is always `[]`. Only the admin bypass at `:62` gets anyone through.
- `middlewares/rbac.js:11` reads **`role_permissions`** via `User.hasPermission`, which is populated.

`routes/sheets.js` imports from rbac.js; users, teams, products, vendors, roles, permissions and userManagement import from auth.js. Identical permission names therefore behave oppositely depending on which file a route happened to import.

Compounding: seven permission names the routes demand (`manage_users`, `manage_teams`, `view_teams`, `manage_products`, `manage_vendors`, `manage_roles`, `manage_permissions`) plus `edit_users` **do not exist in the `permissions` table at all**.

Also latent: `rbac.js:80-108`'s `requireOwnershipOrAdmin` gates admin access on `manage_users` — a permission that does not exist — so that variant can never grant admin. It is currently unimported; whoever imports it next inherits a silent lockout.

Impact: **team_lead is functionally identical to team_member.** Every team/user-management capability the design intends for it is dead. Any per-user permission override written via `PUT /admin/users/:id/permissions` also has no effect on rbac.js-guarded routes.

Suggested fix: pick one store. Given `role_permissions` is populated and `user_permissions` is empty, standardise on rbac.js, add an admin bypass to it, seed the eight missing permission names, and update the auth.js-guarded routers to import from rbac.js. This is the largest single change in the report and should be done deliberately with a full re-run of the authorization block.

---

### BUG-009 — No server-side validation on team response fields
Severity: **High**
Area: Database
Test case: TC-111

Steps to reproduce: as the owning team member, `PUT /api/team-responses/responses/9260/draft` with each body.

Expected: 400 — these are Y/N fields.

Actual:
```
{"vendor_contacted":"MAYBE"}  -> 200, persisted as "MAYBE"
{"deployed_in_ke":"BANANA"}   -> 200, persisted as "BANANA"
```
*(Both reverted; a follow-up scan confirms 0 rows currently hold non-Y/N values.)*

Root cause: `sheet_entries` carries CHECK constraints (`vendor_contacted = ANY (ARRAY['Y','N','Yes','No'])`), but `sheet_responses` — the table team members actually write to, and the one dashboards count — has **no CHECK constraints at all**. `routes/team-responses.js:384-403` filters which *fields* are accepted but never validates their *values*.

Impact: arbitrary strings enter the authoritative patching record. Every dashboard that counts `deployed_in_ke = 'Y'` silently undercounts, and a "MAYBE" answer to *was the vendor contacted* is meaningless in an audit.

Suggested fix: validate the enum fields in the route handler (400 on invalid) **and** add matching CHECK constraints to `sheet_responses` so the DB is the last line of defence.

---

### BUG-010 — Stack traces and raw SQL are returned to the client
Severity: **High**
Area: Security
Test case: TC-193, TC-194

Steps to reproduce: `POST /api/sheet-entries/upload` with a 0-byte CSV.

Expected: 400, generic message.

Actual: 500 with a `details` field containing the full stack:
```
keys: message, error, details
details: "Error: File processing failed: File validation failed: No headers found ... at ..."
```
And on submit/claim, the **raw parameterised SQL** reaches the client verbatim (see BUG-001, BUG-002 evidence blocks).

Root cause: `routes/sheetEntries.js:78-82` returns `details: error.stack` unconditionally. `routes/team-responses.js` and `routes/generation.js` pass `error.message` straight through, which for Knex errors is the full SQL text.

Impact: leaks internal file paths, table and column names, and query shape — a free schema map for an attacker, and noise that hides the real problem from users.

Suggested fix: return a generic message plus a correlation id; log the stack server-side only. Gate any verbose output behind `NODE_ENV !== 'production'`.

---

### BUG-011 — Sheet export 500s for the only non-admin role that has the permission
Severity: **High**
Area: Sheets
Test case: TC-032

Steps to reproduce: `GET /api/sheets/191/export` with a team_lead token.

Expected: 200 + CSV (team_lead holds `export_sheet_data` in the seed).

Actual: **500**. The same call as admin succeeds; as team_member it correctly 403s. So the permission gate passes and the handler then crashes.

Root cause: not yet isolated — the guard is satisfied, so the fault is inside `sheetController.exportSheetData`, most likely a null `team_id`/scope assumption that holds for admin but not for a team-scoped caller. Needs a focused debug pass.

Suggested fix: reproduce with server logs attached, fix the null-handling, add a regression case for each role.

---

### BUG-012 — SSE pushes one team's entry updates to every connected client
Severity: **High**
Area: Notifications
Test case: TC-158

Steps to reproduce: connect two SSE clients from different teams; update an entry as team A.

Expected: only team A (and admins) receive the payload.

Actual: every connected client receives it.

Root cause: `routes/sse.js:133` — `else if (!targetTeamId || client.teamId === targetTeamId)` — when `targetTeamId` is null the filter is a no-op and everyone matches. `routes/sheetEntries.js:342` calls `broadcastToAdmins()` with **no** team argument, so the full updated entry object is fanned out to all connected users.

Impact: the same cross-team leak as BUG-006, but pushed in real time and invisible in HTTP logs.

Suggested fix: make `targetTeamId` required for entry-level events, or default to fanning out to admins only when it is absent.

---

### BUG-013 — Validation failures return 500 instead of 400
Severity: **Medium**
Area: Backend
Test case: TC-047, TC-048, TC-049, TC-052, TC-053, TC-112, TC-191

Steps to reproduce / Actual:
```
0-byte CSV upload                -> 500   (expect 400)
header-row-only CSV              -> 500   (expect 400)
non-xlsx content named .xlsx     -> 500   (expect 400)
duplicate month upload           -> 500   (expect 409) - logic correct, code wrong
over-length response field       -> 500   (expect 400)
malformed JSON body              -> 500   (expect 400)
```
For contrast, the guards that *are* right: wrong file type → 400, >10 MB → 400.

Root cause: `routes/sheetEntries.js:76-83` catches every error into a single 500 branch with no discrimination between user-input faults and server faults. Express's body-parser JSON error is likewise unhandled and falls through to the generic handler.

Impact: monitoring cannot distinguish "user uploaded a bad file" from "the server is broken", so genuine incidents drown in noise. Users are told the server failed when their file was wrong.

Suggested fix: classify errors — validation/parse → 400, conflict → 409, unexpected → 500. Add a JSON body-parser error handler in `app.js`.

---

### BUG-014 — Missing indexes on the two hottest lookups
Severity: **Medium**
Area: Database
Test case: TC-197, TC-198

Evidence — actual indexes:
```
sheet_entries : pkey, idx_advisory_date, idx_advisory_id, idx_assigned_team
sheet_responses: pkey, unique(team_sheet_id, original_entry_id)
team_sheets   : pkey, unique(sheet_id, team_id)
```

- `sheet_entries.sheet_id` — **no index**, despite being the single most common predicate in the app (`where sheet_id = ?` in distribution, team views, exports, dashboards).
- `team_sheets.team_id` — the composite unique leads with `sheet_id`, so the `where team_id = ?` lookups used by **every inline authorisation check** in `sheetEntries.js` cannot use it.
- `sheet_responses.team_sheet_id` — **fine**, it is the leading column of the composite unique. *(The original lead suspected this one; it is cleared.)*

Impact: currently 322 entries / 2254 responses, so it is invisible. At a year of monthly sheets across 7 teams this becomes a sequential scan on every authorisation check.

Suggested fix: `CREATE INDEX ON sheet_entries(sheet_id); CREATE INDEX ON team_sheets(team_id);`

---

### BUG-015 — 25 orphan notifications reference deleted users
Severity: **Medium**
Area: Database
Test case: TC-212

Evidence:
```
notifications w/ missing user -> 25
```
All other orphan checks returned 0 (sheets, team_sheets, responses, team_products), and FK constraints are present on all five child tables.

Root cause: the `notifications.user_id` FK either lacks `ON DELETE CASCADE` or the rows predate it. User deletion does not clean up notifications.

Impact: unread counts and notification queries can surface rows belonging to nobody; row count grows unbounded.

Suggested fix: delete the orphans, then add `ON DELETE CASCADE` to the FK.

---

### BUG-016 — Non-admin hitting an admin route gets a blank page
Severity: **Medium**
Area: Frontend
Test case: TC-240

Steps to reproduce: log in as team_member, navigate to `http://localhost:3001/admin/users`.

Expected: redirect to their dashboard, or a 404 page.

Actual: navbar renders, content area is **empty** (measured length 1 character). No error, no redirect.

Root cause: `frontend/src/App.js:287-304` renders admin routes conditionally — `{user && user.role === 'admin' && (<Route .../>)}` — so for a non-admin the route simply does not exist, and there is **no catch-all `*` route** to absorb the miss.

Note the inconsistency: `/dashboard` and `/team-dashboard` use the `AdminProtectedRoute` / `TeamProtectedRoute` wrappers, while six admin routes use the conditional idiom. Two patterns for the same job.

Suggested fix: add a catch-all `<Route path="*" element={<Navigate to="/" replace />} />`, and standardise on the ProtectedRoute wrappers.

---

### BUG-017 — `sheet_responses` schema diverges from `sheet_entries`
Severity: **Medium**
Area: Database
Test case: TC-112 (Phase 2, Lead I)

Evidence:
| column | `sheet_entries` | `sheet_responses` |
|---|---|---|
| `deployed_in_ke` | varchar(255) | **varchar(50)** |
| `vendor_contacted` | text **+ CHECK** | **varchar(10), no CHECK** |
| `compensatory_controls_provided` | text **+ CHECK** | varchar(10), no CHECK |

The two tables hold the same logical fields with different widths and different constraints. A value that is valid in one is rejected — or silently accepted as garbage — in the other. Over-length input surfaces as BUG-013's 500.

Suggested fix: align types and add the missing CHECK constraints (see BUG-009).

---

### BUG-018 — `sheets.status` never advances past `distributed`
Severity: **Medium**
Area: Sheets
Test case: Phase 1 §4

Evidence: `sheets.status` in the live DB is `distributed` for all 7 rows. Grepping every write site shows only two values are ever written: `draft` (`SheetService.js:91`) and `distributed` (`:204`). Nothing writes `in_progress` or `completed` to `sheets.status`.

Impact: the documented `draft → distributed → in_progress → completed` lifecycle is half-implemented. Any admin view or report keyed on sheet-level completion cannot work. Partly masked by BUG-001, which prevents completion at the team level too.

Suggested fix: decide whether sheet-level status is derived (from its `team_sheets`) or stored. If derived, drop the unused states from the model and docs; if stored, write them when the last team completes.

---

### BUG-019 — `DELETE /api/sheet-entries/all` has no confirmation step
Severity: **Medium**
Area: Sheets
Test case: TC-028

Non-admins are correctly rejected (403 verified). But for an admin this endpoint deletes **every sheet and every entry** with no confirmation token, no scoping parameter, no dry-run and no soft-delete. A single mistaken call destroys the entire dataset irreversibly. No frontend caller exists, so the only trigger is a manual/scripted request.

Suggested fix: require an explicit confirmation parameter (e.g. `?confirm=DELETE_ALL_ENTRIES`), log the actor, and consider soft-delete.

---

### BUG-020 — `backend/.gitignore` is UTF-16 and therefore inert
Severity: **Medium**
Area: Security
Test case: Phase 2, Lead L

Evidence:
```
$ file backend/.gitignore
backend/.gitignore: Unicode text, UTF-16, little-endian text, with CRLF line terminators
$ xxd backend/.gitignore | head -1
00000000: fffe 7500 7000 6c00 6f00 6100 6400 7300  ..u.p.l.o.a.d.s.
```
Git only parses UTF-8 ignore files, so the single rule (`uploads/custom-advisories/`) has never taken effect — uploaded advisory files are not ignored. This is the same class of oversight that produced BUG-004.

Suggested fix: rewrite the file as UTF-8, and add `*-env.txt` while there.

---

### BUG-021 — Sheet editor overflows horizontally at 320px
Severity: **Low**
Area: Frontend
Test case: TC-235

At 320px the editor page scrolls horizontally (`document.scrollWidth > clientWidth`). 768, 1024 and 1440px are clean. The wide response table is the likely cause.

Suggested fix: wrap the table in an `overflow-x: auto` container so the table scrolls inside the page rather than the page scrolling.

---

### BUG-022 — CRA proxy nested under `options`; dead config
Severity: **Low**
Area: Frontend

`frontend/package.json` nests `proxy` and `allowedHosts` inside an `"options"` key. CRA reads only top-level keys, so both are ignored. **Currently harmless** — `frontend/.env` sets `REACT_APP_API_URL=http://localhost:3000/api` and `services/api.js:3` uses it as an absolute `baseURL`, so nothing depends on the proxy. It becomes a real outage the day someone removes that env var.

Suggested fix: delete the `options` wrapper or move the keys to top level.

---

### BUG-023 — Three 0-byte orphan files
Severity: **Low**
Area: Frontend

`frontend/src/services/entryLockingService.js`, `frontend/src/components/TeamSheets/SheetEditorWithLocking.css`, and `frontend/src/components/Admin/Admin` are all 0 bytes. A repo-wide grep found **no importers**, so there is no runtime breakage. *(The original lead expected broken imports; cleared.)*

Worth noting: migration `20250807_001_add_entry_locking.js` exists, so the DB carries entry-locking columns for a feature with no frontend service — dead weight that misleads readers.

Suggested fix: delete the three files; decide whether entry locking is wanted before keeping its columns.

---

### BUG-024 — bcrypt pinned differently in root vs backend
Severity: **Low**
Area: Backend

Root `package.json` pins `^6.0.0`; `backend/package.json` pins `^5.1.0`; installed in `backend/node_modules` is **5.1.1**, which is what runs. Hashes are format-portable across 5.x/6.x (`$2b$`), so nothing breaks. The root pin is unused clutter that will confuse the next person.

Suggested fix: remove bcrypt from the root manifest, or align the ranges.

---

### BUG-025 — `manager` role is referenced but never created
Severity: **Low**
Area: Auth

`routes/userManagement.js` gates five routes on `requireRole(['admin','manager'])`. The seed creates only `admin`, `team_lead`, `team_member`; the live `roles` table contains exactly those three. The `manager` branch is unreachable.

Suggested fix: remove `manager`, or create the role deliberately.

---

### BUG-026 — 13 of 22 seeded permissions are never checked anywhere
Severity: **Low**
Area: Auth

`create_roles, create_teams, delete_roles, delete_teams, delete_users, read_roles, read_teams, read_users, update_roles, update_teams, update_users, manage_team_members, view_monthly_summary` are granted by the seed but no route ever checks them (the routes ask for different names — see BUG-008). They give a false impression that the permission model is finer-grained than it is.

Suggested fix: fold into the BUG-008 rationalisation — reconcile the seeded set against what routes actually require, and delete the rest.

---

### BUG-027 — Submit reports success but never completes the assignment
Severity: **Critical**
Area: Sheets
Test case: TC-105, TC-107
Status: **Fixed**

Found while verifying the BUG-001 fix. With the missing columns added, `PUT /api/team-responses/sheets/:sheetId/complete` returned `200 {"success":true,...}` — but the database told a different story:

```
SUBMIT -> 200 {"success":true,"message":"All entries for sheet marked as completed..."}
  [db] team_sheet.status=in_progress  completed_at=null
```

Root cause: the transaction at `routes/team-responses.js:609-636` updated `sheet_responses` but never touched `team_sheets`. The assignment stayed `in_progress` forever, so admins never saw the sheet as submitted, and `PUT /admin/sheets/:id/teams/:id/unlock` — which requires status `completed` — remained permanently unreachable even after BUG-001 was fixed.

Fix: transition `team_sheets` (status, `completed_at`, `completed_by`) inside the same transaction.

Verified on a migration-built database — the whole chain, previously impossible past step 3:
```
1 start              -> 200   status=in_progress
2 draft save         -> 200
3 SUBMIT             -> 200   status=completed, completed_at=set
4 admin UNLOCK       -> 200   status=in_progress
5 edit after unlock  -> 200
```

Side effect of the same reconciliation work: distribution now creates **7 team_sheets and 14 responses** on a fresh build where it previously created **1 and 0** — the response-initialisation failure had been silently crippling distribution too.

---

## Phase 5 — remaining known gaps

Recorded honestly rather than closed:

- **TC-106 (edit after submit) is now testable and still unenforced.** With submit working, a team member can still save a draft against a `completed` assignment — `routes/team-responses.js:345` filters fields but never checks `team_sheets.status`. This was invisible before because submit never worked. Belongs with the High batch.
- **BUG-019 correction:** the report originally stated "no frontend caller exists" for `DELETE /sheet-entries/all`. That is **wrong** — `frontend/src/components/SheetUpload/SheetUpload.js:223` calls it behind a single `window.confirm`, on the Upload page an admin uses routinely. Risk of a mis-click is higher than first assessed; the server still applies no second factor.


---

### BUG-028 — `GET /api/users/` returns 500 for admin
Severity: **Medium**
Area: Auth
Status: **Open**

Found while verifying BUG-008. `GET /api/users/` 500s for admin with a raw SQL error, on both main and a freshly-built database. Not user-facing today: `AdminUserManagement.js:53` calls `/admin/users` (which returns 200), not `/api/users/`. Left open deliberately — the fix belongs with a review of UserService.getAllUsers rather than bundled into an RBAC change.

---

### BUG-029 — Creating a team has never worked
Severity: **High**
Area: Teams
Status: **Fixed**

Found while verifying BUG-008. `POST /api/teams` returned 500:
```
insert into "teams" ("name", "status") values ($1, $2)
  - column "status" of relation "teams" does not exist
```
`TeamService.createTeam` set `status: 'active'`, but the table uses `is_active`. Team creation from the admin UI had never succeeded.

Verified: POST /api/teams now returns 201 with `is_active: true`; probe team deleted, team count back to 7.
