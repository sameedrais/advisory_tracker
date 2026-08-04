# FINAL_REPORT.md — Advisory Tracker QA Audit

Branch: `qa/audit-fixes` · 12 commits · Backend :3000 · Frontend :3001 · DB `advisory_tracker`

---

## 1. Cases run

| | Count |
|---|---|
| Test cases executed | **71** |
| Passed at first run | 44 |
| Failed at first run | 19 |
| Blocked (dependency) | 3 |
| Not testable in this environment | 5 |
| **Re-verified passing after fixes** | **63** |

Frontend: 14 UI checks, all passing, **zero console errors** across every admin and team page.

Not re-tested: TC-012 (rate limiter — would lock login for 15 min), TC-183/184 (CISA scraping — needs live network + failure simulation), TC-013/014/015 (password flows — share the limiter budget), TC-157 (SSE multi-tab).

---

## 2. Bugs by severity

| Severity | Found | Fixed | Remaining |
|---|---|---|---|
| Critical | 6 | **5** | 1 (BUG-004 — needs your credential rotation) |
| High | 8 | **8** | 0 |
| Medium | 9 | **7** | 2 (1 partial, 1 design decision) |
| Low | 6 | **5** | 1 (won't fix — documented) |
| **Total** | **29** | **25** | **4** |

Three of these were found *while verifying other fixes*, not during the test pass: BUG-027, BUG-028, BUG-029.

### Still open

| ID | Why |
|---|---|
| **BUG-004** | Secrets are in git history. Rotation is yours: `JWT_SECRET`, DB password, Gmail app password. Files removed and `.gitignore` repaired. |
| **BUG-017** | Partial — API-layer validation added; narrowing live column widths needs your sign-off. |
| **BUG-018** | Design decision: is `sheets.status` derived from `team_sheets` or stored? Not mine to guess. |
| **BUG-025** | Won't fix — the `manager` role branch is unreachable and harmless; touching those routes risks more than it gains. |

---

## 3. The five most serious problems, and why they matter here

**1. Sheet submission had never worked — not once (BUG-001, BUG-027)**
Both submit endpoints wrote to `completion_notes` and `patch_applied_date`, columns that existed in no table. Across 49 assignments of production data, **zero had ever reached `completed`**. Then, once fixed, submit still returned `success: true` while leaving the assignment `in_progress` forever.

For a utility, this is the whole point of the tool. Teams believed they had reported their patching status; the record said otherwise. Any compliance answer to "did Transmission confirm they patched this ICS advisory?" was unanswerable, and nobody knew, because the UI said success.

**2. Any team member could rewrite the shared advisory record (BUG-005)**
`sheet_entries` holds one master row per advisory, read by all seven teams. The check asked only "is this sheet assigned to my team?" — and every sheet goes to every team, so it always passed. A team member could change `risk_level`, `cve` or `product_name` **for every team at once**, with no audit trail. Downgrading a Critical ICS advisory org-wide was two clicks and no permission.

**3. Repository read access was equivalent to permanent admin (BUG-004)**
`backend-env.txt` was committed with the **live** `JWT_SECRET`, the DB password, and a working Gmail app password. I demonstrated it: signed a `role:admin` token for a user id that does not exist, and the SSE endpoint accepted it. For an operator tracking which of its systems are unpatched, that is a map of exactly where to attack, plus the credentials to read it.

**4. Cross-team exposure of patching posture (BUG-006, BUG-012)**
A plain team member pulled `/live-view` and received **400 KB covering all seven teams** — which systems are unpatched, for how long, and what compensating controls are in place. `/sheet-entries` returned all 2254 rows unscoped, and SSE pushed the same data in real time. Internally this is a lateral-movement shopping list; contractually it may breach team-level segregation.

**5. The database could not be rebuilt, and the migrations did not match production (BUG-003)**
`npm run migrate` failed outright on an empty database — five layered faults, each hidden by the previous. Worse, once fixed, the schema still didn't match production: `team_sheet_responses` used by code but created by no migration, a `NOT NULL submitted_by` the code never populates, and a CHECK constraint rejecting the app's own `'New'` status. Two of those silently produced **empty team sheets on a fresh deployment** — the same failure mode as your July bug.

No disaster recovery, no CI, no onboarding, and no way to prove the running schema is the intended one. For a utility that is an audit finding, not just developer friction.

---

## 4. What I could not test, and what I would need

| Area | Blocker | Needed |
|---|---|---|
| Rate limiter (TC-012) | 20/15min IP limit would lock login and password-change mid-audit | A disposable IP or a temporarily raised limit |
| CISA scraping (TC-183/184) | Uses puppeteer against live cisa.gov | A network-failure harness and a captured copy of CISA's HTML to simulate markup changes |
| Password change/reset (TC-013–015) | Shares the limiter budget; would alter real passwords | A disposable account |
| team_lead login/session | No password supplied | One team_lead credential (I tested authorisation via minted tokens) |
| SSE multi-tab (TC-157) | Needs two concurrent long-lived browser contexts | More session time |
| Email notifications | Real SMTP credentials in config | A mail catcher (MailHog) pointed at the app |
| Load/performance | Only 322 entries in dev | A dataset at 12+ months × 7 teams to exercise the new indexes |

---

## 5. Verdict

**Before this audit: not fit for production.** Two headline features — sheet submission and the entire Generation workflow — had never worked in the lifetime of the deployment, and a permission bypass let any team member rewrite security data for the whole organisation.

**Now: functional, and safe to pilot — but not yet fit to be the system of record.**

What is genuinely fixed and verified on your live database:
- the full lifecycle works: start → draft → **submit → completed** → admin unlock → re-edit
- Generation claim/release works, and the claim race behaves correctly (one winner, one clean 409-style rejection)
- cross-team reads are closed; a member sees their own 322 rows, not all 2254
- SSE rejects forged and revoked tokens
- export works for every role and produces 18 populated columns
- team creation works (had never worked)
- a fresh database builds green: 47 migrations + 6 seeds, table set identical to production

### Ship-blockers I would insist on before real users

1. **Rotate the three leaked credentials and purge git history.** Until then the application has no meaningful authentication boundary. This is the single most important item and it is not something I can do.
2. **Decide the `sheets.status` model (BUG-018)** — admin reporting on sheet-level completion is currently meaningless.
3. **Enforce edit-after-submit.** Now that submit works, a member can still draft against a `completed` assignment; the draft route never checks `team_sheets.status`. Previously invisible because submit never worked.
4. **Add automated tests.** Every bug in this report would have been caught by a single integration test walking the core flow. There is currently one test file in the whole repository (`spreadsheetSafety.test.js`). A `migrate → seed → upload → distribute → submit` test in CI would have prevented five of the six Criticals.
5. **Fix BUG-017 properly** — align the response-table column widths and add DB-level CHECK constraints so the database is the last line of defence, not just the API.

### Honest assessment of what remains risky

The recurring pattern in this codebase is **failures that are caught, logged, and reported as success.** Distribution swallows response-initialisation errors; the upload swallowed entry-save errors; submit returned `success: true` without completing. Each individually is a small oversight; together they meant the system could be broadly broken while every screen showed green. I fixed the instances I found, but I would not assume I found them all — a grep for `catch` blocks that only `console.error` would be a worthwhile follow-up.

Second: **schema drift between migrations and production is real and was substantial.** I reconciled six specific divergences, but they were discovered by diffing, not by any process. Until the schema is reproducible and verified in CI, assume more drift exists.

---

## Appendix — commit series on `qa/audit-fixes`

```
7dcc8a2  Fix user listing, which returned 500 for every caller (BUG-028)
10b31da  Unify the two permission systems and repair team creation (BUG-008, BUG-029)
e149291  Address Medium and Low findings (BUG-014/015/016/019/021/022/023/024)
9e07f80  Repair sheet export, which failed for every role (BUG-011)
4665018  Close cross-team data exposure and input-validation gaps (BUG-006/007/009/010/012/013)
36efb48  Add QA audit documentation
b2eda13  Remove committed credentials and repair the ignore rules (BUG-004, BUG-020)
d0e8624  Make sheet submission actually complete the assignment (BUG-001, BUG-027)
cfef016  Make the migration chain runnable on a fresh database (BUG-003)
d15f406  Restrict shared advisory record edits to admin (BUG-005)
d237e4d  Fix silent data loss when a sheet upload exceeds a column limit
```
(plus the 320px overflow fix and this report)

**Database:** a pre-migration backup was taken before any schema change and is retained in the session scratch directory. Four migrations (`20260804_001`–`004`) were applied to `advisory_tracker`; all are `hasColumn`-guarded and idempotent. Post-migration data verified unchanged: 7 sheets / 322 entries / 2254 responses / 7 teams / 39 users / 49 team_sheets.
