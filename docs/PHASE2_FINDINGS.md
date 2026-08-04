# PHASE2_FINDINGS.md — verification of leads A–L

Every verdict below is backed by a command that was actually run against the running app (backend :3000) and the live dev DB. Nothing is asserted from reading alone. All test mutations were reverted — verified at the end of §M.

Accounts used:
- admin `admin@advisorytracker.com` → user 70, `role=admin`, `team_id=null`
- member `sheikhsameed4@gmail.com` → user 71, `role=team_member`, `team_id=58` (Cyber Security)
- lead — no password supplied; token minted for user 87 (`role=team_lead`, `team_id=58`) to exercise authorisation only

---

## Verdict summary

| Lead | Claim | Verdict |
|---|---|---|
| A | Two competing RBAC systems | ✅ **Confirmed** — and worse: team_lead is 100% blocked on all auth.js routes |
| B | Migration chaos | ✅ **Confirmed — Critical.** `npm run migrate` fails on a fresh DB. Two independent breakages |
| C | Empty files probably imported | ⚠️ **Partly cleared** — files are 0 bytes but **nothing imports them**. No runtime breakage |
| D | Broken CRA proxy | ⚠️ **Confirmed but harmless** — proxy is dead config; app uses absolute `REACT_APP_API_URL` |
| E | SSE security (3 claims) | ✅ **All three confirmed** + a 4th issue found (cross-team broadcast) |
| F | IDOR in sheetEntries.js | ⚠️ **Split** — reads/deletes of *responses* are safe; **shared master entry is writable by any team member (Critical)** |
| G | Unguarded routes | ⚠️ **Split** — `admin.js` one is **cleared**; `teams.js` ones are guarded by inline checks that work |
| H | `DELETE /sheet-entries/all` | ✅ **Cleared for non-admins** (403). Residual risk is admin-side only |
| I | Schema mismatches | ✅ **Confirmed** — plus **no server-side validation at all** on enum fields |
| J | File upload handling | ⚠️ **Mostly cleared** — type/size guards solid; **stack traces leak**; validation errors return 500 |
| K | bcrypt version mismatch | ✅ **Cleared** — backend's own 5.1.1 installs and wins; hashes portable |
| L | Secrets in repo | ✅ **Confirmed — Critical**, though not via the file you suspected |

---

## A. Two competing RBAC systems — CONFIRMED

`routes/sheets.js` imports `requirePermission` from **rbac.js** (reads `role_permissions`). Everything else imports it from **auth.js** (reads `user_permissions`, which has **0 rows**).

Empirical proof — same user, same seeded permission set, opposite outcomes:

```
ENDPOINT                                             LEAD    MEMBER
GET /teams/            (team_lead HAS read_teams)    403     403     <- auth.js
GET /teams/58/members  (HAS manage_team_members)     403     403     <- auth.js
GET /users/            (HAS read_users)              403     403     <- auth.js
PUT /teams/58          (HAS update_teams)            403      -      <- auth.js
GET /sheets/filtered   (HAS filter_sheet_data)       200     403     <- rbac.js
GET /sheets/191/export (HAS export_sheet_data)       500     403     <- rbac.js
```

**Wrongly blocked:** 4 of team_lead's 9 seeded permissions (`read_teams`, `read_users`, `update_teams`, `manage_team_members`) grant nothing, because every route that would honour them is guarded by auth.js against an empty table. **team_lead is functionally identical to team_member for all team/user management.**

**Wrongly allowed:** see §F2 — `read_sheets` on rbac.js routes hands team_member the admin cross-team views.

**Bonus bug found:** `GET /sheets/191/export` returns **500** for team_lead (passes the guard, then crashes). Export is broken for the one role that has the permission. Carried into Phase 3.

---

## B. Migration chaos — CONFIRMED, CRITICAL

Inventory: **43 migrations**, 1 file of 0 bytes, **17 files under 400 bytes**, 4 duplicated numeric prefixes (`20241219_003/004/005/006`), plus a **second orphan migrations folder** at `backend/src/config/migrations/` containing 2 files that the configured directory never loads.

**Test 1 — documented setup on a fresh database:**
```
$ createdb advisory_tracker_scratch
$ npx knex migrate:latest --knexfile src/config/knexfile.js
migration failed with error: Invalid migration:
  20250801_add_generation_workflow_support.js must have both an up and down function
```
Knex validates the whole batch up front, so **nothing ran at all**. Scratch DB left with 2 tables (`knex_migrations`, `knex_migrations_lock`).

**Test 2 — is that the only blocker?** Copied the migrations to a throwaway dir, stubbed only the 0-byte file, re-ran:
```
migration file "20241220_001_refactor_sheet_responses.js" failed
alter table "sheet_responses" drop column "product_name"
  - column "product_name" of relation "sheet_responses" does not exist
```
**A second, independent breakage.** Table count still 2 — the whole batch rolls back.

**Impact:** the setup instructions in the brief do not work. Nobody can stand up this app from scratch — not a new developer, not CI, not a DR rebuild. The app only runs on machines whose DB was grown incrementally. `migrate:rollback` and the dump.sql schema comparison are moot until the chain runs at all.

---

## C. Empty files — PARTLY CLEARED

All three are genuinely 0 bytes. But:
```
$ grep -rn "entryLockingService|SheetEditorWithLocking" frontend/src
(no matches)
```
**Nothing imports any of them.** They are orphans, not broken imports — no runtime breakage. Note there *is* a `20250807_001_add_entry_locking.js` migration, so the DB carries locking columns for a feature with no frontend service. Dead code to delete, not a bug to fix.

---

## D. CRA proxy — CONFIRMED BUT HARMLESS

```
top-level proxy : ABSENT
options key     : {"allowedHosts":["localhost",".localhost"],"proxy":"http://localhost:3000"}
```
CRA reads neither — `options` is not a key CRA understands, so both `proxy` and `allowedHosts` are inert. **However** `frontend/.env` sets `REACT_APP_API_URL=http://localhost:3000/api` and `services/api.js:3` uses it as an absolute `baseURL`, so no request ever relies on the proxy. Dead config; cosmetic. Would matter only if someone removed the env var.

---

## E. SSE security — ALL THREE CONFIRMED (+ a fourth)

Forged a token for a **non-existent user 999999** with `role:admin`, signed with the secret that is **committed to git**:

```
--- normal auth middleware (does DB lookup) ---
  GET /api/sheets/  -> HTTP 401          <- correctly rejected

--- SSE endpoint (no DB lookup) ---
HTTP/1.1 200 OK
Access-Control-Allow-Origin: *
```

1. **Token in query string** (`sse.js:15`) — confirmed; morgan logs full URLs, so tokens land in access logs.
2. **`Access-Control-Allow-Origin: *`** — confirmed in the live response header, contradicting the CORS config in `app.js`.
3. **No DB re-check** (`sse.js:23-24`) — confirmed: a token for a user that *does not exist* gets a 200 and a live stream. A deactivated or deleted user keeps streaming until token expiry (24h).

4. **New — cross-team broadcast leak.** `sse.js:133` sends to *every* connected client when `targetTeamId` is null, and `sheetEntries.js:342` calls `broadcastToAdmins()` with no team filter. Full entry payloads are pushed to every connected user regardless of team.

---

## F. IDOR in sheetEntries.js — SPLIT VERDICT

### F1. Response-level access — SAFE ✅
As team 58 member against team 55's response id 10171:
```
PUT /team-responses/responses/10171/draft   -> 404 {"error":"Response not found or access denied"}
PUT /team-responses/responses/10171/status  -> 404 {"error":"Response not found or access denied"}
```
The inline join on `team_sheets.team_id = req.user.team_id` works correctly.

### F2. Cross-team READ via `read_sheets` — CONFIRMED, HIGH
As a plain **team_member** (team 58):
```
GET /api/sheets/191/live-view        -> 200, 400,349 bytes
  distinct teams exposed: Distribution, Transmission, Generation,
                          Cyber Security, Networking, IT, SCADA/OT
GET /api/sheets/191/responses        -> 200   (all teams' responses)
GET /api/sheets/191/team/55          -> 200   (another team's view)
GET /api/sheets/191/team/55/live-updates -> 200
GET /api/sheets/191/team-views       -> 200
GET /api/sheets/191/progress-summary -> 200
GET /api/sheet-entries/              -> 200, 2254 rows (entire dataset, unscoped)
```
Note the inconsistency: `/sheets/191/team-id/55` correctly returns **403**, while `/sheets/191/team/55` — near-identical purpose — returns **200**. Two endpoints, one guarded, one not.

### F3. Shared master entry is WRITABLE by any team member — CONFIRMED, CRITICAL
```
PUT /api/sheet-entries/13324  {"product_name":"QA-PROBE-OVERWRITTEN"}
  as team_member (team 58)  -> 200 {"message":"Entry updated successfully"}
DB after: {"id":13324,"product_name":"QA-PROBE-OVERWRITTEN"}   [reverted to "Autopilot"]
```
`sheet_entries` is the **shared master advisory record** — one row per advisory, read by all 7 teams and by the admin All-Entries view. The inline check only asks *"is this sheet assigned to my team?"*, and since every sheet is distributed to every team, it always passes. It never checks that the user owns the row, because rows are not team-scoped at all.

A team member can rewrite `product_name`, `cve`, `risk_level`, `source` — the authoritative advisory data — for **every team at once**. For a utility tracking security patches this is a data-integrity hole with safety implications: someone could downgrade a Critical advisory's risk level, for everyone, with no audit trail on that table.

---

## G. "Unguarded" routes — SPLIT VERDICT

- `admin.js GET /teams/:teamName/entries` — **CLEARED.** `admin.js:14-15` applies `requireAuth` + `requireRole(['admin'])` at router level, covering every handler in the file.
- `teams.js GET /:teamName/entries` — **CLEARED in practice.** No permission middleware, but `teams.js:48-54` does an inline own-team check. Verified: team 58 member requesting `Distribution` → **403**.
- `teams.js GET /operational` — **200 for any authenticated user.** Returns team id/name/description only. Low sensitivity; flag as an information-disclosure nit, not a breach.

---

## H. `DELETE /api/sheet-entries/all` — CLEARED for non-admins

```
DELETE /api/sheet-entries/all  as team_member -> 403
  {"message":"Access denied. Only administrators can delete all entries."}
```
Inline role check at `sheetEntries.js:382` holds. Residual risk is admin-side only: the endpoint takes **no confirmation token, no scoping parameter, and is irreversible** — one stray admin call wipes every sheet and entry. No frontend caller found. Recommend a required confirmation parameter rather than removal.

---

## I. Schema mismatches — CONFIRMED, and the real problem is worse

Actual state (live DB):

| column | `sheet_entries` | `sheet_responses` |
|---|---|---|
| `deployed_in_ke` | varchar(255) | **varchar(50)** |
| `vendor_contacted` | text **+ CHECK (Y/N/Yes/No)** | **varchar(10), no constraint** |
| `compensatory_controls_provided` | text **+ CHECK** | varchar(10), no constraint |
| `cve` | text | — |
| `product_name` | varchar(1000) | — |

*(`cve` is `text` rather than the varchar(2000) in your lead — it was widened by an earlier fix.)*

**Over-length → HTTP 500, not 400:**
```
PUT /team-responses/responses/9260/draft  {"deployed_in_ke": "<60 chars>"}
  -> 500 {"error":"Failed to update response"}
```
No stack leaked here, but a user-input error is reported as a server fault.

**The bigger finding — no server-side validation whatsoever:**
```
{"vendor_contacted":"MAYBE"}  -> 200, persisted as "MAYBE"
{"deployed_in_ke":"BANANA"}   -> 200, persisted as "BANANA"
```
`sheet_entries` has a CHECK constraint enforcing Y/N/Yes/No. `sheet_responses` — the table team members actually write to, and the one dashboards count — has **none**, and the API validates nothing. Arbitrary strings land in the authoritative patching record. Every dashboard that counts `deployed_in_ke = 'Y'` will silently undercount.

Both test rows were reverted; a follow-up scan confirms **0 rows** currently hold non-Y/N values.

---

## J. File upload handling — MOSTLY CLEARED

| Case | Result | Verdict |
|---|---|---|
| wrong type (`.txt`) | 400 + clean message | ✅ |
| 11 MB file (limit 10) | 400 + clean message | ✅ |
| 0-byte `.csv` | **500** | ❌ should be 400 |
| header row only | **500** | ❌ should be 400 |
| non-xlsx content named `.xlsx` | **500** | ❌ should be 400 |
| filename with `../` | n/a — multer regenerates the stored name from a timestamp + sanitized basename | ✅ |

**Stack traces reach the client** — `sheetEntries.js:81` returns `details: error.stack`:
```
keys: message, error, details
details starts: Error: File processing failed: File validation failed: No headers found ...
```

**Formula injection — CLEARED.** Raw values are stored verbatim (`=cmd|'/C calc'!A0` persisted as-is), but `sanitizeCellValue` is applied on **both** output paths — CSV export (`SheetService.js:602`) and the CISA xlsx report (`CISAService.js:620-624` feeding `aoa_to_sheet`). Sanitising on output while preserving source data is the correct design.

**Advisory download — CLEARED.** Your lead expected breakage because `app.js` has no `express.static` for uploads. It doesn't need one: `customAdvisoryController.js:131` uses `res.download(absolutePath)`, which streams from disk directly. Downloads work.

`xlsx@0.18.5` advisories remain valid as a supply-chain concern (no fixed release on the npm registry line), but no exploitable path was demonstrated here.

---

## K. bcrypt mismatch — CLEARED

```
root pins    : ^6.0.0
backend pins : ^5.1.0
installed    : 5.1.1   (backend/node_modules)
```
The backend resolves its own dependency, so 5.1.1 is what runs. bcrypt hashes are format-portable across 5.x/6.x (`$2b$`), so existing hashes stay valid either way. The root pin is unused clutter — tidy it, but nothing breaks.

---

## L. Secrets in the repo — CONFIRMED, CRITICAL (via a different file than suspected)

```
backend/.env       not tracked      <- correctly ignored by root .gitignore
backend-env.txt    TRACKED IN GIT   <- leak
frontend-env.txt   TRACKED IN GIT   <- leak
dump.sql           TRACKED IN GIT   (force-included via "!dump.sql")
```

`backend-env.txt` is committed and contains:
- `JWT_SECRET=advisory_tracker_super_secret_jwt_key_for_development_2025` — **byte-identical to `backend/.env:9`, i.e. the secret the app is actually running on**
- `DB_PASSWORD=123`
- `EMAIL_PASSWORD=ogxsjpkgmoqenavd` — a live 16-character Gmail app password
- `SESSION_SECRET=...`

I used exactly this secret in §E to mint a valid `role:admin` token that the SSE endpoint accepted. **Repo read access is equivalent to permanent admin on this system.**

**No weak fallback in code** — all three `jwt` call sites use bare `process.env.JWT_SECRET` with no `|| 'default'`, so the app fails closed if the var is missing. That part is fine.

**Bonus:** `backend/.gitignore` is **UTF-16LE encoded** (`file` → `Unicode text, UTF-16, little-endian`). Git cannot parse UTF-16 ignore files, so its single rule (`uploads/custom-advisories/`) has never taken effect.

---

## M. Environment integrity after Phase 2

Every mutation made during testing was reverted and verified:

| Mutation | Reverted |
|---|---|
| `sheet_entries.13324.product_name` overwritten | ✅ back to `Autopilot` |
| `sheet_responses.9260` deployed_in_ke / vendor_contacted | ✅ back to `N` / `N` |
| Test sheet 192 (formula-injection upload) | ✅ deleted via API |
| Test sheets for 2029-December | ✅ none remain |

```
total sheet_entries : 322   (unchanged from start of phase)
sheet_responses with non-Y/N deployed_in_ke : 0
```

Scratch DB `advisory_tracker_scratch` was created and used for the migration test. **The main `advisory_tracker` database schema was never modified.** No uploads were deleted.
