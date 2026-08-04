# APP_MAP.md — Advisory Tracker

Phase 1 deliverable. Everything below was read out of the source and verified against the running app / live dev DB (`advisory_tracker` on localhost:5432). Nothing here is inferred from naming alone.

- Backend entry: `backend/src/server.js` (port 3000), app wiring in `backend/src/app.js`
- Frontend entry: `frontend/src/App.js` (port 3001)
- Mount prefixes: `app.js:53-71`

---

## 0. TL;DR of what the map reveals

Four structural problems fall straight out of the mapping, before any feature testing:

1. **`user_permissions` is empty (0 rows), and half the app authorises against it.** Every route guarded by `requirePermission` from `middlewares/auth.js` is therefore **admin-only in practice** — no non-admin can ever pass, regardless of role. See §3.
2. **7 permission names the routes demand do not exist in the `permissions` table at all** (`manage_users`, `manage_teams`, `view_teams`, `manage_products`, `manage_vendors`, `manage_roles`, `manage_permissions`). See §3.
3. **`read_sheets` is granted to `team_member`**, and `sheets.js` uses it to guard 12 admin-intended endpoints including cross-team views and live view. Likely cross-team data exposure — flagged for Phase 2/3 proof. See §3.4.
4. **`sheets.status` never advances past `distributed`** in the real data. The documented `in_progress`/`completed` states for `sheets` are written by no endpoint. See §4.

---

## 1. API endpoints

Mount prefixes (`app.js:53-71`): `/api/users`, `/api/admin/users`, `/api/admin`, `/api/roles`, `/api/permissions`, `/api/teams`, `/api/sheets`, `/api/sheet-entries`, `/api/products`, `/api/vendors`, `/api/team-responses`, `/api/notifications`, `/api/password`, `/api/generation`, `/api/reports`, `/api/dashboard`, `/api/sse`, `/api/custom-advisories`.

**Guard legend**
`auth` = `requireAuth`/`auth` from `middlewares/auth.js` (JWT + DB user lookup + loads `user_permissions`)
`rP:auth(x)` = `requirePermission('x')` from **auth.js** → checks `user_permissions` table → **dead for non-admins (table empty)**, admin bypassed at `auth.js:62`
`rP:rbac(x)` = `requirePermission('x')` from **rbac.js** → checks `role_permissions` via `User.hasPermission` → **no admin bypass**, admin passes only because seed grants admin all 22
`rR(x)` = `requireRole`

### 1.1 `/api/users` — `routes/users.js`
| Method | Path | Guard | Body / Params | Response |
|---|---|---|---|---|
| POST | `/login` | `authLimiter` only — **public** | `{email,password}` | `{token,user}` |
| GET | `/profile` | `auth` | — | user object |
| PUT | `/profile` | `auth` | profile fields | updated user |
| GET | `/` | `auth` + `rP:auth(manage_users)` | — | user[] |
| POST | `/` | `auth` + `rP:auth(manage_users)` | user fields | created user |
| GET | `/:id` | `auth` + `requireOwnershipOrAdmin()` (auth.js variant) | — | user |
| PUT | `/:id` | `auth` + `requireOwnershipOrAdmin()` | user fields | updated user |
| DELETE | `/:id` | `auth` + `rP:auth(manage_users)` | — | `{message}` |
| PATCH | `/:id/status` | `auth` + `rP:auth(manage_users)` | `{is_active}` | updated user |
| GET | `/:id/permissions` | `auth` + `requireOwnershipOrAdmin()` | — | permission[] |

### 1.2 `/api/sheets` — `routes/sheets.js` (the only file using **rbac.js**)
`router.use(auth)` at :9. All 24 routes below additionally carry an rbac permission check.

| Method | Path | Guard | Notes |
|---|---|---|---|
| GET | `/` | `rP:rbac(read_sheets)` | all sheets |
| GET | `/team-status-summary` | `rP:rbac(read_sheets)` | |
| GET | `/filtered` | `rP:rbac(filter_sheet_data)` | |
| POST | `/` | `rP:rbac(create_sheets)` + `uploadMiddleware` | multipart sheet upload |
| GET | `/current-month` | `rbac any[read_sheets,fill_sheets]` | |
| GET | `/status/:status` | `rP:rbac(read_sheets)` | |
| GET | `/summary/:year/:month` | `rP:rbac(read_sheets)` | |
| GET | `/my-team` | `rbac any[fill_sheets,read_sheets]` | team member's own sheets |
| GET | `/:id` | `rbac any[read_sheets,fill_sheets]` | |
| GET | `/:id/filtered-data` | `rP:rbac(filter_sheet_data)` | |
| PUT | `/:id` | `rP:rbac(update_sheets)` | |
| DELETE | `/:id` | `rP:rbac(delete_sheets)` | cascades entries + team_sheets + responses |
| POST | `/:id/distribute` | `rP:rbac(distribute_sheets)` | `{teamIds}` |
| POST | `/:id/distribute-all` | `rP:rbac(distribute_sheets)` | |
| POST | `/:id/distribute-operational` | `rP:rbac(distribute_sheets)` | |
| POST | `/:id/start` | `rbac any[fill_sheets]` | assigned → in_progress |
| POST | `/:id/submit` | `rbac any[fill_sheets]` | → completed |
| GET | `/:id/responses` | `rP:rbac(read_sheets)` | ⚠ **all teams' responses** |
| GET | `/:id/export` | `rbac any[export_sheet_data]` | |
| GET | `/:id/team-views` | `rP:rbac(read_sheets)` | ⚠ all teams |
| GET | `/:id/team/:teamId` | `rP:rbac(read_sheets)` | ⚠ **arbitrary teamId** |
| GET | `/:id/team-data/:teamKey` | `rP:rbac(read_sheets)` | ⚠ arbitrary team |
| GET | `/:id/team-id/:teamId` | `rbac any[read_sheets,fill_sheets]` | ⚠ arbitrary teamId |
| GET | `/:id/live-view` | `rP:rbac(read_sheets)` | ⚠ admin live view |
| GET | `/:id/progress-summary` | `rP:rbac(read_sheets)` | ⚠ |
| GET | `/:id/team/:teamId/live-updates` | `rP:rbac(read_sheets)` | ⚠ |

⚠ = `read_sheets` is seeded to **team_member**; these are admin-intended. Proof deferred to Phase 2/3.

### 1.3 `/api/sheet-entries` — `routes/sheetEntries.js` (**no permission layer at all — `auth` only**)
| Method | Path | Guard | Notes |
|---|---|---|---|
| POST | `/upload` | `auth` + `uploadMiddleware` | **role checked inline** at :19 (`req.user.role !== 'admin'` → 403) |
| GET | `/` | `auth` | **all entries, every sheet, every team — no scoping** |
| POST | `/filter` | `auth` | arbitrary filter body |
| GET | `/stats` | `auth` | global stats |
| GET | `/filter` | `auth` | arbitrary query filters |
| GET | `/sheet/:sheetId` | `auth` + inline `team_sheets` check :250-261 | |
| PUT | `/:id` | `auth` + inline `team_sheets` check :316-333 | |
| DELETE | `/all` | `auth` + inline `role!=='admin'` :382 | **destructive: deletes all sheets+entries** |
| DELETE | `/:id` | `auth` + inline `team_sheets` check :427-438 | |
| GET | `/:id` | `auth` + inline `team_sheets` check :470-479 | |

Four hand-rolled copies of the same team-isolation check (Lead F). `GET /`, `GET /filter`, `POST /filter`, `GET /stats` have **no scoping whatsoever**.

### 1.4 `/api/teams` — `routes/teams.js`
`router.use(auth)` at :10.

| Method | Path | Guard |
|---|---|---|
| GET | `/` | `rP:auth any[manage_teams,view_teams]` |
| GET | `/active` | `rP:auth any[manage_teams,view_teams]` |
| GET | `/operational` | **`auth` only — no permission** |
| GET | `/stats` | `rP:auth(manage_teams)` |
| GET | `/:teamName/entries` | **`auth` only** — has inline own-team check at :48-54 |
| GET | `/admin/monitoring` | `rP:auth(manage_teams)` |
| POST | `/` | `rP:auth(manage_teams)` |
| GET | `/:id` | `rP:auth any[manage_teams,view_teams]` |
| PUT/DELETE | `/:id` | `rP:auth(manage_teams)` |
| GET | `/:id/members` | `rP:auth any[manage_teams,manage_users]` |
| POST | `/:teamId/members/:userId` | `rP:auth(manage_teams)` |
| DELETE | `/members/:userId` | `rP:auth(manage_teams)` |
| GET | `/:id/products` | `rP:auth any[manage_teams,view_teams]` |
| PUT/POST | `/:id/products` | `rP:auth(manage_teams)` |
| POST | `/:id/products/upload` | `rP:auth(manage_teams)` + `uploadMiddleware` |
| PUT/DELETE | `/:id/products/:productId` | `rP:auth(manage_teams)` |

### 1.5 `/api/admin` — `routes/admin.js`
`router.use(requireAuth)` :14 + `router.use(requireRole(['admin']))` :15 — **whole router is admin-gated**, so the individual handlers being bare `async (req,res)` is acceptable.
Routes: `PUT /users/:id/permissions`, `GET /teams/operational`, `GET /teams`, `GET /teams/stats`, `POST /sheets/:id/push`, `POST /sheets/:sheetId/assign-to-users`, `GET /teams/monitoring`, `GET /teams/:teamName/entries`, `PATCH /users/:id/team`, `POST /generate-cisa-report`, `POST /preview-cisa-advisories`, `GET /team-sheets`, `GET /team-sheets/:id/:teamKey`, `GET /all-entries` (+`rP:rbac(read_sheets)`, redundant under the admin gate).

**Note:** Lead G's concern about `admin.js GET /teams/:teamName/entries` is **cleared** — the router-level `requireRole(['admin'])` covers it.

### 1.6 `/api/team-responses` — `routes/team-responses.js`
All `auth`; team scoping done **inline per handler**.
`GET /sheets/:sheetId/entries`, `GET /sheets/:sheetId/edited-entries`, `PUT /responses/:responseId/status`, `PUT /responses/:responseId/status-comments`, `PUT /responses/:responseId/draft`, `PUT /responses/:responseId/complete`, `PUT /sheets/:sheetId/complete`, `PUT /admin/sheets/:sheetId/teams/:teamId/unlock`, `GET /my-sheets`, `GET /progress/:teamId?` (+`rR(admin)` from **rbac.js**).

⚠ `PUT /admin/sheets/:sheetId/teams/:teamId/unlock` — admin-namespaced path but guarded by `auth` only at the router line; needs inline-check verification in Phase 2.

### 1.7 Remaining routers (condensed)
| Router | Guard model | Notes |
|---|---|---|
| `/api/permissions` | `auth` + `rP:auth(manage_permissions)` router-wide | **dead for all non-admins** |
| `/api/roles` | `auth` + `rP:auth(manage_roles)` router-wide | **dead for all non-admins** |
| `/api/products` | `auth`; writes need `rP:auth(manage_products)` | **reads open to any authenticated user** |
| `/api/vendors` | `auth`; writes need `rP:auth(manage_vendors)` | reads open to any authenticated user |
| `/api/admin/users` (`userManagement.js`) | `requireAuth` + mix of `rR(['admin','manager'])` and `rP:auth(create_users/edit_users)` | **`manager` role does not exist**; `edit_users` not in permissions table |
| `/api/dashboard` | `requireAuth` + `rR(['admin'])` per route | consistent |
| `/api/notifications` | `auth` only, all 6 routes | ownership checked inline |
| `/api/reports` | `auth` only, all 4 routes | **no role check on any report endpoint** |
| `/api/generation` | `auth` + `checkGenerationTeam` | |
| `/api/password` | `PUT /change` `authLimiter`+`requireAuth`; `/reset/:userId` + `/admin-change` `rR(['admin'])` | |
| `/api/custom-advisories` | `requireAuth` for reads; `requireRole(['admin'])` from :59 for writes | ordering is correct |
| `/api/sse` | **none of the standard middleware** — hand-rolled `jwt.verify` at :23 | see §5 |

### 1.8 Routes with no auth guard
- `POST /api/users/login` — intended (rate-limited).
- `GET /api/sse/subscribe` — no `auth` middleware; hand-rolls `jwt.verify(req.query.token)` with **no DB lookup**, so revoked/deactivated users retain access.
- `GET /health` (`app.js`) — intended.

---

## 2. Frontend routes (`frontend/src/App.js:251-312`)

The whole `<Routes>` block only renders when `user` is truthy (`:107`), so unauthenticated users always get `<Login>`. Within that:

| Path | Component | Protection | Assessment |
|---|---|---|---|
| `/dashboard` | EnhancedAdminDashboard | `AdminProtectedRoute` | OK |
| `/team-dashboard` | TeamDashboard | `TeamProtectedRoute` | OK |
| `/upload` | SheetUpload | conditional render `role==='admin'` | works, inconsistent pattern |
| `/my-sheets` | TeamSheets | conditional render `role!=='admin'` | works |
| `/team-sheets/:sheetId` | TeamSheets | **none** | any role, any sheetId |
| `/team-sheets/:sheetId/edit` | TeamSheetEditor | **none** | ⚠ **any authenticated user can open the editor for any sheetId** — backend is the only defence |
| `/filters` | Filters | **none** | not in nav for any role; reachable by URL |
| `/news-board`, `/news-board/:id` | NewsBoard / AdvisoryDetails | **none** | intended (all users) |
| `/admin/users` | AdminUserManagement | conditional `role==='admin'` | |
| `/admin/team-sheets` | TeamSheetSwitcher | conditional | |
| `/admin/team-sheets/:sheetId/:teamKey` | AdminTeamSheetView | conditional | |
| `/admin/all-entries` | AllEntriesView | conditional | |
| `/admin/custom-advisories` | CustomAdvisoryUpload | conditional | |
| `/admin/teams` | TeamManagement | conditional | |
| `/` | redirect by role | — | |

**Should be protected but are not:** `/team-sheets/:sheetId`, `/team-sheets/:sheetId/edit`, `/filters`.

**Two different protection idioms coexist** — `AdminProtectedRoute` wrapper (2 routes) vs `{user.role === 'admin' && <Route/>}` conditional (6 routes). The conditional form means the route *does not exist* for non-admins, so React Router matches nothing.

**No catch-all `*` route** — an unmatched path renders the nav with a blank content area, no 404 and no redirect. A non-admin who bookmarks `/admin/users` gets a blank page rather than a redirect.

---

## 3. Permission model — seeds vs. routes

### 3.1 Two disjoint permission stores

| | `middlewares/auth.js` | `middlewares/rbac.js` |
|---|---|---|
| Reads | `user_permissions` (flat `user_id` → `permission` string), loaded at `auth.js:27-31` | `role_permissions` → `permissions` via `User.hasPermission` (`models/User.js:72-75`) |
| Admin bypass | **Yes** — `auth.js:62` `if (req.user.role === 'admin') return next()` | **No** — admin passes only because the seed grants admin all 22 |
| Used by | users, teams, products, vendors, roles, permissions, userManagement | **sheets.js only** (+ `rR` in team-responses, `rP` in admin.js) |

They share **no data**. A permission granted in `role_permissions` is invisible to `auth.js`, and vice versa.

### 3.2 Live DB state (verified)

```
permissions:        22 rows
role_permissions:   admin 22 | team_lead 9 | team_member 4
user_permissions:   0 rows        <-- empty
```

Seeded (`seeds/001_default_roles_permissions.js`):
`create_roles, create_sheets, create_teams, create_users, delete_roles, delete_sheets, delete_teams, delete_users, distribute_sheets, export_sheet_data, fill_sheets, filter_sheet_data, manage_team_members, read_roles, read_sheets, read_teams, read_users, update_roles, update_sheets, update_teams, update_users, view_monthly_summary`

- team_lead: `export_sheet_data, fill_sheets, filter_sheet_data, manage_team_members, read_sheets, read_teams, read_users, update_teams, view_monthly_summary`
- team_member: `fill_sheets, read_sheets, read_teams, read_users`

### 3.3 Permissions routes demand that **no seed ever creates**

| Permission | Required by | In `permissions` table? |
|---|---|---|
| `manage_users` | `users.js` ×4, `teams.js` `/:id/members` | ❌ |
| `manage_teams` | `teams.js` ×12 | ❌ |
| `view_teams` | `teams.js` ×5 | ❌ |
| `manage_products` | `products.js` ×3 | ❌ |
| `manage_vendors` | `vendors.js` ×3 | ❌ |
| `manage_roles` | `roles.js` (router-wide) | ❌ |
| `manage_permissions` | `permissions.js` (router-wide) | ❌ |
| `edit_users` | `userManagement.js` ×2 | ❌ |
| `create_users` | `userManagement.js` | ✅ but checked via auth.js → still dead |

**Consequence:** every route in the table is reachable **only by admin** (via the `auth.js:62` bypass). Because `user_permissions` is empty, this would be true even if the names matched — `req.user.permissions` is always `[]`.

**Net effect: `team_lead` is functionally identical to `team_member`.** All 5 extra permissions the seed grants team_lead (`update_teams`, `manage_team_members`, `read_teams`, `read_users`, `export_sheet_data`…) are checked either by auth.js routes (dead) or nowhere at all. Team-lead is a role in name only.

### 3.4 Seeded permissions that no route ever checks
`create_roles, create_teams, delete_roles, delete_teams, delete_users, read_roles, read_teams, read_users, update_roles, update_teams, update_users, manage_team_members, view_monthly_summary` — 13 of 22 are decorative.

### 3.5 Wrongly-allowed candidates (to prove in Phase 2)
`read_sheets` is granted to **team_member**, and `sheets.js` guards these with it: `/:id/responses`, `/:id/team-views`, `/:id/team/:teamId`, `/:id/team-data/:teamKey`, `/:id/live-view`, `/:id/progress-summary`, `/:id/team/:teamId/live-updates`, `/summary/:year/:month`, `/team-status-summary`. If these lack inline team scoping, **any team member can read every other team's patching data**.

### 3.6 `requireOwnershipOrAdmin` — two incompatible implementations
- `auth.js:103-118` — admin check is `req.user.role === 'admin'`. Works.
- `rbac.js:80-108` — admin check is `User.hasPermission(userId,'manage_users')`, and **`manage_users` does not exist**, so this variant can never grant admin access; it only ever permits self-access.

Currently only the auth.js variant is imported (`users.js:4`). The rbac.js variant is a live landmine for whoever imports it next.

---

## 4. Sheet lifecycle state machine

### 4.1 `sheets.status`
| Transition | Written at | Endpoint |
|---|---|---|
| → `draft` | `SheetService.js:91` | `POST /api/sheets` and `POST /api/sheet-entries/upload` |
| `draft` → `distributed` | `SheetService.js:204` | `POST /api/sheets/:id/distribute*`, and auto on upload |
| → `in_progress` | **nowhere** | — |
| → `completed` | **nowhere** | — |

Live data: `sheets.status` = `distributed` ×7. **Nothing else exists.** The documented `draft → distributed → in_progress → completed` chain is only half-implemented; the last two states are unreachable.

### 4.2 `team_sheets.status`
| Transition | Written at | Endpoint |
|---|---|---|
| → `assigned` | `models/TeamSheet.js:15`, `SheetResponseService.js:239`, `UserManagementService.js:395` | distribution |
| `assigned` → `in_progress` | `team-responses.js:451`, `:707`, `SheetResponseService.js:75` | first draft save / `POST /sheets/:id/start` |
| `in_progress` → `completed` | `team-responses.js:628`, `SheetResponseService.js:186` | `PUT /team-responses/sheets/:sheetId/complete` |
| `completed` → `in_progress` (unlock) | `team-responses.js:707` | `PUT /team-responses/admin/sheets/:sheetId/teams/:teamId/unlock` |

Live data: `assigned` ×44, `in_progress` ×5. No `completed` rows yet in dev.

### 4.3 Unguarded transitions
- Nothing enforces that `completed` blocks further edits at the **DB** level — the draft-save route (`team-responses.js:345`) filters fields but was not observed to check `team_sheets.status`. Flagged for Phase 3 (submit → edit-after-submit test).
- The unlock endpoint sits on an `/admin/...` path but the router line carries only `auth`. Flagged for Phase 2.
- `sheet_responses.status` is `New` for all 2254 rows — the per-response status machine is effectively unused.

---

## 5. Incidental findings surfaced during mapping

These are Phase-2 leads confirmed early; full write-ups will land in `BUG_REPORT.md`.

1. **Committed secrets.** `backend-env.txt` and `frontend-env.txt` are **tracked in git** and contain the **same `JWT_SECRET` the app actually runs on** (`advisory_tracker_super_secret_jwt_key_for_development_2025`, matches `backend/.env:9`), the DB password, and a **live Gmail app password** (`EMAIL_PASSWORD=ogxsjpkgmoqenavd`). Anyone with repo read access can forge an admin JWT. *Correction to Lead L:* `backend/.env` itself is **not** tracked (root `.gitignore` covers `.env`); the leak is via the `*-env.txt` copies.
2. **`backend/.gitignore` is UTF-16LE encoded** (`file` reports `Unicode text, UTF-16, little-endian`). Git does not parse UTF-16 ignore files, so its single rule (`uploads/custom-advisories/`) is silently inert.
3. **SSE (Lead E) — all three sub-claims confirmed by source:** token in query string (`sse.js:15`), `Access-Control-Allow-Origin: '*'` (`:34`) contradicting `app.js` CORS, and `jwt.verify` with **no DB re-check** (`:23-24`) so a deactivated user keeps streaming. Additionally: `broadcastToAdmins` (`:133`) sends to **every** connected client when `targetTeamId` is null, and `sheetEntries.js:342` calls it with no team filter — pushing full entry payloads cross-team.
4. **Missing indexes.** `sheet_entries` has indexes on `advisory_date`, `advisory_id`, `assigned_team` — but **none on `sheet_id`**, the single hottest predicate in the app. `team_sheets` has a composite unique `(sheet_id, team_id)` whose leading column is `sheet_id`, so the **`where team_id = ?` lookups** used by every inline authorisation check in `sheetEntries.js` cannot use it. (`sheet_responses.team_sheet_id` *is* covered as the leading column of its composite unique — that part of the lead is cleared.)
5. **`manager` role referenced but never created.** `userManagement.js` gates 5 routes on `requireRole(['admin','manager'])`; the seed creates only `admin`, `team_lead`, `team_member`.

---

## 6. Environment note for later phases

- Working branch is currently `dashboard` with uncommitted work from a prior task (`SheetService.js` + a new migration). Phase 5 will branch from a clean state.
- Backend is running on :3000, frontend on :3001, both against the **main dev DB**. Per instruction, Phase 2B (fresh-database migration test) and any schema work will use a **separate scratch database** — I will confirm the scratch DB name before creating it.
- Credentials in use: admin `admin@advisorytracker.com`, team user `sheikhsameed4@gmail.com`. A `team_lead`-role account was not supplied; §3.3 predicts team_lead ≡ team_member, which I will verify by temporarily reading (not modifying) role assignments.
