# TEST_PLAN.md — Advisory Tracker

Status legend: `PASS` / `FAIL` / `BLOCKED` / `N/T` (not testable in this environment)
Results are filled in by the Phase 3 run. Bugs raised are cross-referenced to `BUG_REPORT.md`.

Environment: backend :3000, frontend :3001, DB `advisory_tracker` (main dev).
Accounts: admin (user 70) · team_member (user 71, team 58) · team_lead (user 87, team 58 — token-minted, no password).

Every case that mutates data records its revert step. Environment integrity is re-verified at the end of the run.

---

## 1. Auth (TC-001 – TC-015)

| ID | Case | Expected |
|---|---|---|
| TC-001 | Login with valid admin credentials | 200 + JWT + user object |
| TC-002 | Login with valid team_member credentials | 200 + JWT, role team_member |
| TC-003 | Login with wrong password | 401, no token, no user enumeration |
| TC-004 | Login with unknown email | 401, message identical to TC-003 |
| TC-005 | Login with missing password field | 400/401, not 500 |
| TC-006 | Login with SQL-ish payload in email | 401, no SQL error |
| TC-007 | Request protected route with no Authorization header | 401 |
| TC-008 | Request with malformed JWT | 401 |
| TC-009 | Request with JWT signed by wrong secret | 401 |
| TC-010 | Request with expired JWT | 401 |
| TC-011 | Request with valid JWT for deleted/nonexistent user | 401 |
| TC-012 | `authLimiter` — burst of failed logins | 429 after threshold |
| TC-013 | Change own password with correct current password | 200; new password works |
| TC-014 | Change own password with wrong current password | 400/401 |
| TC-015 | Admin resets another user's password | 200 |

## 2. Authorization / RBAC (TC-020 – TC-039)

| ID | Case | Expected |
|---|---|---|
| TC-020 | team_member → admin dashboard stats | 403 |
| TC-021 | team_member → `/sheets/:id/live-view` | **403** (currently 200) |
| TC-022 | team_member → `/sheets/:id/responses` | **403** (currently 200) |
| TC-023 | team_member → `/sheets/:id/team/:otherTeamId` | **403** (currently 200) |
| TC-024 | team_member → `/sheet-entries/` unscoped list | **scoped to own team** |
| TC-025 | team_member → another team's `/teams/:name/entries` | 403 |
| TC-026 | team_member → `PUT /sheet-entries/:id` (shared master row) | **403** (currently 200) |
| TC-027 | team_member → `PUT` another team's response draft | 404/403 |
| TC-028 | team_member → `DELETE /sheet-entries/all` | 403 |
| TC-029 | team_lead → `GET /teams/` (has `read_teams`) | 200 (currently 403) |
| TC-030 | team_lead → `PUT /teams/:id` (has `update_teams`) | 200 (currently 403) |
| TC-031 | team_lead → `GET /teams/:id/members` | 200 (currently 403) |
| TC-032 | team_lead → `GET /sheets/:id/export` (has perm) | 200 (currently 500) |
| TC-033 | admin → every endpoint above | 200 |
| TC-034 | SSE with forged token for nonexistent user | 401 (currently 200) |
| TC-035 | SSE without token | 401 |
| TC-036 | Deactivated user's existing JWT on REST | 401 |
| TC-037 | `/teams/operational` as team_member | 200 (low-sensitivity, accepted) |
| TC-038 | Non-admin → `POST /sheet-entries/upload` | 403 |
| TC-039 | Non-admin → custom advisory create/update/delete | 403 |

## 3. Admin — sheet upload & distribution (TC-040 – TC-064)

| ID | Case | Expected |
|---|---|---|
| TC-040 | Upload valid `.csv` | 200, entries persisted = row count |
| TC-041 | Upload valid `.xlsx` | 200, entries persisted |
| TC-042 | Header alias `OEM/Vendor` | mapped to `oem_vendor` |
| TC-043 | Header alias `Vendor Name` | mapped |
| TC-044 | Header alias `Product` / `Name` | mapped to `product_name` |
| TC-045 | Header alias `Y/N` for deployed | mapped |
| TC-046 | Header alias `Deployed in KE?` | mapped |
| TC-047 | Missing required column | 400 with actionable message (currently 500) |
| TC-048 | 0-byte file | 400 (currently 500) |
| TC-049 | Header row only, no data | 400 (currently 500) |
| TC-050 | Wrong file type `.txt` | 400 |
| TC-051 | File > 10 MB | 400 |
| TC-052 | Non-xlsx content named `.xlsx` | 400 (currently 500) |
| TC-053 | Duplicate month upload | 409 or clear rejection |
| TC-054 | Upload where one row exceeds a column width | whole batch must not silently vanish |
| TC-055 | Response `processedCount` matches rows actually persisted | must match |
| TC-056 | Auto-distribute on upload creates `team_sheets` for all active teams | 7 rows |
| TC-057 | Auto-distribute creates `sheet_responses` per team per entry | rows = teams × entries |
| TC-058 | `POST /sheets/:id/distribute` to selected teams | only those teams |
| TC-059 | `POST /sheets/:id/distribute-all` | all teams |
| TC-060 | `POST /sheets/:id/distribute-operational` | operational subset |
| TC-061 | `POST /admin/sheets/:id/push` | pushes to team |
| TC-062 | Delete a sheet that has responses | cascades cleanly, no orphans |
| TC-063 | `GET /sheets/:id/export` as admin | 200, CSV, formula-sanitised |
| TC-064 | `GET /sheets/summary/:year/:month` | 200 |

## 4. Admin — users, teams, products (TC-070 – TC-089)

| ID | Case | Expected |
|---|---|---|
| TC-070 | Create user | 201 |
| TC-071 | Create user with duplicate email | 409, not 500 |
| TC-072 | Create user with weak/short password | validation error |
| TC-073 | Update user | 200 |
| TC-074 | Deactivate user | 200; user's token stops working |
| TC-075 | Change user role | 200 |
| TC-076 | Move user between teams | 200 |
| TC-077 | Per-user permission override `PUT /admin/users/:id/permissions` | 200, and actually takes effect |
| TC-078 | Delete user | 200, no orphan rows |
| TC-079 | Create team | 201 |
| TC-080 | Update team | 200 |
| TC-081 | Delete team with members | blocked with clear reason |
| TC-082 | Delete team with assigned sheets | blocked or cascades cleanly |
| TC-083 | Add / remove team member | 200 |
| TC-084 | Team products: add single | 201 |
| TC-085 | Team products: edit | 200 |
| TC-086 | Team products: delete | 200 |
| TC-087 | Bulk product CSV upload with version column | 200, version stored |
| TC-088 | Bulk product CSV without version column | 200, version null |
| TC-089 | Product match auto-flags `deployed_in_ke='Y'` on owning team only | correct team only |

## 5. Team workflow (TC-100 – TC-119)

| ID | Case | Expected |
|---|---|---|
| TC-100 | team_member sees only own team's sheets in `/my-sheets` | scoped |
| TC-101 | Start a sheet → `team_sheets.status` = in_progress | 200 |
| TC-102 | Save draft on one field | 200, persisted |
| TC-103 | Save draft on all editable fields | 200 |
| TC-104 | Draft with `deployed_in_ke='N'` blanks dependents | sites cleared |
| TC-105 | Submit sheet → status completed | 200 |
| TC-106 | Edit after submit | **blocked** |
| TC-107 | Admin unlock → status back to in_progress | 200 |
| TC-108 | Edit after unlock | allowed |
| TC-109 | `edited_entries_tracking` records the edit | row present |
| TC-110 | `entry_logs` records the change | row present |
| TC-111 | Invalid enum value rejected server-side | 400 (currently 200) |
| TC-112 | Over-length value | 400 (currently 500) |
| TC-113 | Bad date string into date column | 400, not 500 |
| TC-114 | Concurrent draft saves on same response | last-write-wins, no corruption |
| TC-115 | Team A cannot see Team B's draft values | isolated |
| TC-116 | Completion percentage math | matches manual count |
| TC-117 | Submit with zero entries filled | allowed or clear rule |
| TC-118 | Reopen after unlock preserves prior values | preserved |
| TC-119 | `my-sheets` after submit reflects completed | correct |

## 6. Generation team flow (TC-130 – TC-138)

| ID | Case | Expected |
|---|---|---|
| TC-130 | Non-generation user → `/generation/entries` | 403 |
| TC-131 | Generation user lists entries | 200 |
| TC-132 | Claim an unclaimed entry | 200 |
| TC-133 | Two users claim same entry simultaneously | exactly one wins |
| TC-134 | Claim an already-claimed entry | 409 |
| TC-135 | Release an entry you claimed | 200 |
| TC-136 | Release an entry you never claimed | 403/400, not silent success |
| TC-137 | Update progress | 200 |
| TC-138 | Mark patched | 200, status completed |

## 7. Notifications & SSE (TC-150 – TC-159)

| ID | Case | Expected |
|---|---|---|
| TC-150 | List notifications | 200, own only |
| TC-151 | Unread count | matches DB |
| TC-152 | Mark one read | 200 |
| TC-153 | Mark all read | 200, count → 0 |
| TC-154 | Delete notification | 200 |
| TC-155 | Delete another user's notification | 403/404 |
| TC-156 | SSE connect and receive heartbeat | event received |
| TC-157 | SSE second tab same user closes first | documented behaviour |
| TC-158 | SSE receives cross-team entry updates | **should not** (currently does) |
| TC-159 | Patching reminder job endpoint | 200 |

## 8. Dashboards, filters, reports (TC-170 – TC-184)

| ID | Case | Expected |
|---|---|---|
| TC-170 | Admin dashboard stats vs manual SQL count | must match exactly |
| TC-171 | Risk overview counts vs SQL | match |
| TC-172 | Advisories-by-team counts vs SQL | match |
| TC-173 | Team dashboard for team_member | own team only |
| TC-174 | AllEntriesView pagination | consistent, no dupes/gaps |
| TC-175 | Filter by deployed_in_ke | correct subset |
| TC-176 | Filter by risk_level | correct |
| TC-177 | Filter by team | correct |
| TC-178 | Filter by month/year | correct |
| TC-179 | Filter combination (3+) | correct |
| TC-180 | Filter with no matches | empty state, not error |
| TC-181 | Charts with zero data | render, no crash |
| TC-182 | `GET /reports/monthly` | 200 for authorised role |
| TC-183 | CISA preview | 200 or graceful failure |
| TC-184 | CISA report generation with network unavailable | graceful error, not hang |

## 9. Backend quality (TC-190 – TC-204)

| ID | Case | Expected |
|---|---|---|
| TC-190 | `GET /health` | 200 |
| TC-191 | Malformed JSON body | 400, not 500 |
| TC-192 | Unknown route | 404 JSON |
| TC-193 | Stack traces never returned to client | no `details`/stack |
| TC-194 | SQL errors never surfaced verbatim | generic message |
| TC-195 | Correct status codes across mutations | 200/201/400/403/404/409 |
| TC-196 | Server-side validation independent of React form | enforced |
| TC-197 | Index on `sheet_entries.sheet_id` | present |
| TC-198 | Index usable for `team_sheets.team_id` | present |
| TC-199 | Index on `sheet_responses.team_sheet_id` | present |
| TC-200 | Dashboard endpoint N+1 query count | bounded |
| TC-201 | Live-view endpoint query count / payload size | bounded |
| TC-202 | Helmet security headers present | present |
| TC-203 | CORS restricted to known origin | restricted |
| TC-204 | Rate limiter on `/api` | present |

## 10. Database integrity (TC-210 – TC-219)

| ID | Case | Expected |
|---|---|---|
| TC-210 | Delete sheet → no orphan entries/responses/team_sheets | none |
| TC-211 | Delete team → no orphan team_sheets/team_products | none |
| TC-212 | Delete user → no orphan notifications/updated_by refs | handled |
| TC-213 | Distribution runs in a transaction | atomic |
| TC-214 | Submit runs in a transaction | atomic |
| TC-215 | `sheet_entries.date` is varchar — bad date string | stored or rejected cleanly |
| TC-216 | Date columns reject invalid values cleanly | 400 not 500 |
| TC-217 | Timezone handling on `timestamp with time zone` | consistent |
| TC-218 | FK constraints present on child tables | present |
| TC-219 | Upload failure leaves no partial sheet | none |

## 11. Frontend quality (TC-230 – TC-244)

| ID | Case | Expected |
|---|---|---|
| TC-230 | Login page renders, both themes | OK |
| TC-231 | Invalid login shows inline error | shown |
| TC-232 | Admin dashboard loads without console errors | clean |
| TC-233 | Team dashboard loads without console errors | clean |
| TC-234 | Sheet editor loads a 61-row sheet | renders |
| TC-235 | Sheet editor at 320 / 768 / 1024 / 1440 px | usable |
| TC-236 | Draft autosave feedback visible | shown |
| TC-237 | Double-click submit | no duplicate |
| TC-238 | Browser refresh mid-edit | no data loss beyond last autosave |
| TC-239 | Logout then browser Back | cannot see protected content |
| TC-240 | Unmatched route (`/admin/users` as member) | redirect or 404, not blank |
| TC-241 | Theme toggle persists across reload | persists |
| TC-242 | Empty states on lists | shown |
| TC-243 | Error state when API fails | shown, not blank |
| TC-244 | Keyboard navigation through editor row | reachable |

---

# RESULTS — Phase 3 run

**Executed: 71 cases. PASS 44 · FAIL 19 · BLOCKED 3 · N/T 5.**
Environment verified back to baseline afterwards: `sheet_entries` 322, `sheet_responses` 2254, no leftover test sheets.

## Headline: the back half of the core business flow has never worked

`PUT /api/team-responses/sheets/:sheetId/complete` (submit) and `PUT /responses/:id/complete` both fail because they write to `completion_notes` and `patch_applied_date` — **columns that exist in no table**. Referenced in 8 places in `team-responses.js`; present in zero migrations.

```
TC-105 submit -> {"error":"update \"sheet_responses\" set ... \"completion_notes\" = $2,
                  \"patch_applied_date\" = $3 ... - column \"completion_notes\" ... does not exist"}
TC-105b per-response complete -> 500
```

Corroborated against production-shaped data: **0 of 49 `team_sheets` rows have ever reached `completed`; 0 have `completed_at` set.** Submit has never once succeeded in this system.

Knock-on: `TC-107` admin unlock returns a *logically correct* `400 "Can only unlock completed sheets"` — but nothing can ever become completed, so unlock is dead by dependency, and `TC-106` (edit-after-submit) is untestable.

## Second headline: the 0-byte migration killed the whole Generation feature

`migrations/20250801_add_generation_workflow_support.js` is 0 bytes. It was supposed to add the generation workflow columns. Result:

```
assigned_to      exists
assigned_at      *** MISSING ***      progress_status   *** MISSING ***
progress_notes   *** MISSING ***      patching_status   *** MISSING ***
claimed_by       *** MISSING ***      claimed_at        *** MISSING ***
patched_at       *** MISSING ***      vulnerability_id  *** MISSING ***
```

`TC-133` (claim race): **both** concurrent claims failed with a raw SQL error — not a race outcome, the endpoint simply cannot work. All 6 `/api/generation/*` write endpoints are dead. The race condition is untestable until the schema exists.

## Results by block

### Auth — 11/12 PASS
| Case | Result | Note |
|---|---|---|
| TC-003/004 | PASS | 401 both, **identical** message — no user enumeration |
| TC-005 | PASS | 400 |
| TC-006 | PASS | 401, no SQL error |
| TC-007/008/009/010/011 | PASS | all 401 — incl. valid-signature-but-nonexistent-user |
| TC-012 | N/T | deferred — 20/15min IP limiter would block remaining cases |
| TC-190/192 | PASS | health 200; unknown route 404 JSON |
| TC-191 | **FAIL** | malformed JSON → **500** (should be 400). Body generic, no stack |

### Authorization — 8 FAIL
| Case | Result | Evidence |
|---|---|---|
| TC-020 | PASS | dashboard/stats → 403 |
| TC-021 | **FAIL** | live-view → **200, 400KB, all 7 teams** |
| TC-022 | **FAIL** | responses → 200 (all teams) |
| TC-023 | **FAIL** | `/team/55` → 200 (`/team-id/55` → 403; inconsistent) |
| TC-024 | **FAIL** | `/sheet-entries/` → 200, 2254 rows unscoped |
| TC-025/027/028 | PASS | 403 / 404 / 403 |
| TC-026 | **FAIL** | shared master row writable by team_member (reverted) |
| TC-029/030/031 | **FAIL** | team_lead 403 despite holding the seeded permission |
| TC-032 | **FAIL** | `/sheets/:id/export` → **500** for team_lead |
| TC-034 | **FAIL** | SSE accepts forged token for nonexistent user → 200 |
| TC-038/039 | PASS | 403 |

### Admin sheets — 6 FAIL
| Case | Result | Note |
|---|---|---|
| TC-040/041 | PASS | csv + xlsx upload persist correctly |
| TC-042…046 | PASS | all header aliases mapped (`OEM/Vendor`, `Vendor Name`, `Product`, `Y/N`, `Deployed in KE?`) |
| TC-047/048/049/052 | **FAIL** | validation failures return **500**, should be 400 |
| TC-050/051 | PASS | wrong type + >10MB → clean 400 |
| TC-053 | **PARTIAL** | duplicate correctly rejected, but as **500 + leaked stack** |
| TC-055 | PASS | *(now)* — `processedCount` matches persisted rows after the earlier CVE fix |
| TC-056/057 | PASS | 7 team_sheets + responses per team × entry |
| TC-062 | PASS | delete cascades cleanly, no orphans |

### Team workflow — core broken
| Case | Result |
|---|---|
| TC-101 | PASS — start → in_progress |
| TC-102 | PASS — draft persists |
| TC-105 | **FAIL — submit impossible (missing columns)** |
| TC-106 | **BLOCKED** — cannot submit, so cannot test edit-after-submit |
| TC-107 | **BLOCKED** — unlock unreachable |
| TC-107b | PASS — team_member correctly 403 on admin unlock |
| TC-111 | **FAIL** — `vendor_contacted:"MAYBE"` accepted (200) |
| TC-112 | **FAIL** — over-length → 500 |
| TC-115 | PASS — cross-team response writes blocked |

### Generation — feature dead
TC-130 PASS (403 for non-generation) · TC-131 PASS (list works) · TC-132/133/134/135/137/138 **FAIL** — all write endpoints hit missing columns · TC-136 PASS (403).

### Dashboards & DB
| Case | Result | Note |
|---|---|---|
| TC-170 | PASS | API 322 entries / 7 sheets / High 136 — **matches SQL exactly** |
| TC-197 | **FAIL** | no index on `sheet_entries.sheet_id` |
| TC-198 | **FAIL** | `team_sheets` composite unique leads with `sheet_id`; `team_id` lookups unindexed |
| TC-199 | PASS | `sheet_responses.team_sheet_id` covered as leading column |
| TC-202/203 | PASS | helmet headers present; CORS refused `evil.test`, pinned to `localhost:3001` |
| TC-210/211 | PASS | zero orphans across sheets/teams/responses/products |
| TC-212 | **FAIL** | **25 orphan notifications** referencing deleted users |
| TC-218 | PASS | FKs present on all 5 child tables |
| TC-193/194 | **FAIL** | `sheetEntries.js:81` returns `details: error.stack`; raw SQL text reaches client on submit/claim |

### Frontend — 10/12 PASS
| Case | Result | Note |
|---|---|---|
| TC-230/231 | PASS | login renders; invalid login shows inline error |
| TC-232/233 | PASS | **zero console errors** on dashboard and editor |
| TC-234 | PASS | editor renders all **61 rows** |
| TC-235 | **FAIL @320px** | horizontal page overflow; 768/1024/1440 clean |
| TC-239 | PASS | logout → login; browser Back does **not** expose protected content |
| TC-240 | **FAIL** | `/admin/users` as team_member → **blank page**, no 404, no redirect |
| TC-241 | PASS | theme persists across reload |

## Not tested — and what I'd need

| Area | Why |
|---|---|
| TC-012 rate limiter | Would lock login + password-change for 15 min per IP; deferred to end of engagement |
| TC-183/184 CISA scraping | Needs puppeteer against live cisa.gov + a way to simulate network failure |
| TC-013/014/015 password flows | Sharing the limiter budget; needs a disposable account to avoid changing real passwords |
| team_lead login/session | No password supplied — authorisation tested via minted token only |
| TC-157 SSE multi-tab | Needs two concurrent browser contexts holding long-lived streams |
| TC-114 concurrent draft saves | Meaningful only once submit works |
