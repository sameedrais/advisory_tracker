# Frontend Documentation

Developer reference for the Advisory Tracker React app. Everything here was read out of the source in `frontend/src` — no assumed behaviour.

For the API this app talks to, see [`BACKEND.md`](./BACKEND.md). For install/run instructions see [`../SETUP.md`](../SETUP.md).

---

## Table of contents

1. [Folder structure](#1-folder-structure)
2. [Architecture](#2-architecture)
3. [Route map](#3-route-map)
4. [Component hierarchy](#4-component-hierarchy)
5. [Services, hooks and utilities reference](#5-services-hooks-and-utilities-reference)
6. [Component reference](#6-component-reference)
7. [Sequence diagrams](#7-sequence-diagrams)
8. [Known inconsistencies](#8-known-inconsistencies)

---

## 1. Folder structure

```
frontend/
├── public/                index.html and static assets
└── src/
    ├── index.js            Entry point: mounts <App /> into the DOM
    ├── App.js               Auth bootstrap, theme toggle, and every <Route>
    ├── App.css               Global layout/animation styles
    ├── components/
    │   ├── Auth/            Login, ChangePassword, ProtectedRoute
    │   ├── layout/           AppNavbar (top nav bar)
    │   ├── Dashboard/        TeamDashboard + its DashboardBulletin panel
    │   ├── Admin/            10 admin-only pages and their modals
    │   ├── TeamSheets/       The team sheet list and per-sheet editor
    │   ├── Advisories/       News Board + advisory detail page
    │   ├── Filters/          Standalone advanced-filter search page
    │   ├── SheetUpload/      Admin sheet upload page
    │   └── common/           Shared building blocks (Modal, Pagination, ...)
    ├── services/             One file per backend resource - all axios calls live here
    ├── hooks/                useNotifications - the one shared custom hook
    └── utils/                Pure helper functions, no React or network code
```

### Key files

| File | Purpose |
|---|---|
| `App.js` | Owns the single piece of global state that matters: `user` (from `authService`, backed by `localStorage`). Renders `<Login>` when logged out, or the navbar plus every route when logged in. Also owns the light/dark `theme` toggle. |
| `services/api.js` | The shared axios instance. Attaches `Authorization: Bearer <token>` to every request and hard-redirects to `/login` on any `401` response. |
| `components/Auth/ProtectedRoute.js` | The single route-guard used by every protected route - checks `user` exists and (optionally) that `user.role` is in an allowed list. |
| `hooks/useNotifications.js` | Fetches, polls and mutates notifications; shared by the one `NotificationPanel` used in both the admin and team navbars. |
| `utils/responseRules.js` / `utils/sheetSort.js` | The two pieces of business logic split out of `TeamSheetEditor` so the ~800-line form component isn't also carrying the field-cascade rules and the sort model. |

---

## 2. Architecture

Create React App (`react-scripts` 5), React 18, React Router 6, Bootstrap 5 (CSS + JS bundle) with a large layer of hand-written CSS per component, Chart.js 4 via `react-chartjs-2` for the two admin dashboard charts, and `react-toastify` for toast notifications. **There is no Redux, Context API, or other global state library** — the only cross-cutting state is `user`, held in a single `useState` in `App.js` and passed down as a prop.

```mermaid
flowchart TD
    subgraph Browser
        LS[("localStorage<br/>token + user")]
        App["App.js<br/>user state, theme, routing"]
        Login["Login.js"]
        Navbar["AppNavbar"]
        Pages["Route components<br/>(Dashboard / TeamSheets / Admin / ...)"]
        Services["services/*.js<br/>one file per backend resource"]
        ApiClient["services/api.js<br/>axios instance"]
        SSE["EventSource<br/>(TeamSheetEditor only)"]
    end

    Backend[("Express API<br/>/api/*")]

    Login -->|"authService.login()"| ApiClient
    ApiClient -->|"stores token + user"| LS
    App -->|"reads on mount"| LS
    App -->|"user prop"| Navbar
    App -->|"user prop"| Pages
    Pages --> Services
    Services --> ApiClient
    ApiClient -->|"Authorization: Bearer token<br/>(request interceptor)"| Backend
    Backend -->|"401 anywhere"| ApiClient
    ApiClient -->|"clear token, redirect to /login<br/>(response interceptor)"| LS

    Pages -.->|"?token=<jwt> query param"| SSE
    SSE -.->|"event stream"| Backend
```

### How a page gets its data

Every page component follows the same shape: `useState` for the data plus a `loading`/`error` flag, a `useEffect` that calls one or more `services/*.js` functions on mount, and plain conditional rendering (`if (loading) return <Spinner/>`) rather than a suspense/query library. Filtering, sorting and pagination for already-loaded lists are done client-side with `useMemo` (see `NewsBoard`, `CustomAdvisoryUpload`, `TeamDashboard`); server-side filtering only happens where the dataset is too large to load in full (`Filters.js` posts to a filter endpoint instead).

### Auth and route protection

`authService` (`services/authService.js`) is the only thing that touches the `token`/`user` keys in `localStorage`, aside from `api.js`'s interceptor clearing them on a 401. `App.js` calls `authService.verifyToken()` once on mount (which hits `GET /users/profile` to confirm the token is still valid against the database, not just decodable) and stores the result in `user` state. Every protected route is wrapped in `<ProtectedRoute user={user} roles={[...]}>`, which redirects to `/` (and `App.js`'s role-based redirect there sends the user to the right landing page) rather than rendering nothing.

### Real-time updates

Only one component opens a live connection to the backend: `TeamSheetEditor` opens a raw `EventSource` to `GET /api/sse/subscribe?token=<jwt>` (see [BACKEND.md §7.3](./BACKEND.md#73-sse-live-updates)) to sync entry/response edits made by teammates working the same sheet concurrently. Every other "live" admin view (`AdminTeamSheetView`, `EnhancedAdminDashboard`) instead polls on a 30-second `setInterval` — see [§8](#8-known-inconsistencies).

---

## 3. Route map

All routes are declared in `App.js` and only render once `user` is loaded; while logged out, the app renders `<Login>` directly regardless of URL. Every entry below is wrapped in `<ProtectedRoute>`.

| Path | Roles allowed | Component | Notes |
|---|---|---|---|
| `/dashboard` | `admin` | `EnhancedAdminDashboard` | |
| `/team-dashboard` | `team_member` | `TeamDashboard` | |
| `/upload` | `admin` | `SheetUpload` | |
| `/my-sheets` | `team_member` | `TeamSheets` | |
| `/team-sheets/:sheetId` | any authenticated | `TeamSheets` | Backend scopes results to the caller's own team |
| `/team-sheets/:sheetId/edit` | any authenticated | `TeamSheetEditor` | |
| `/filters` | any authenticated | `Filters` | |
| `/news-board` | any authenticated | `NewsBoard` | |
| `/news-board/:id` | any authenticated | `AdvisoryDetails` | |
| `/admin/users` | `admin` | `AdminUserManagement` | |
| `/admin/team-sheets` | `admin` | `TeamSheetSwitcher` (exports `TeamSubmissionsOverview`) | |
| `/admin/team-sheets/:sheetId/:teamKey` | `admin` | `AdminTeamSheetView` | |
| `/admin/all-entries` | `admin` | `AllEntriesView` | |
| `/admin/custom-advisories` | `admin` | `CustomAdvisoryUpload` | |
| `/admin/teams` | `admin` | `TeamManagement` | |
| `/` | any | — | Redirects to `/dashboard` (admin) or `/team-dashboard` (everyone else) |
| `*` (anything else) | any | — | Redirects to `/` |

A role mismatch (e.g. a `team_member` hitting `/dashboard`) redirects to `/`, which then redirects onward by role — it never renders a blank page.

---

## 4. Component hierarchy

### 4.1 App shell

```mermaid
flowchart TD
    App["App"] --> Login["Login"]
    App --> Navbar["AppNavbar"]
    App --> ChangePassword["ChangePassword"]
    App --> Routes["<Routes> (see §3 Route map)"]
    Navbar --> NotificationPanel["NotificationPanel"]
    NotificationPanel -.->|"uses"| useNotifications["useNotifications hook"]
```

### 4.2 Dashboard and team-sheet area

```mermaid
flowchart TD
    TeamDashboard --> DashboardBulletin
    TeamSheets["TeamSheets<br/>(list, tabs, search)"]
    TeamSheetEditor["TeamSheetEditor<br/>(single sheet form)"] --> EntryRow
    EntryRow --> TagInput["TagInput (common)"]
```

`TeamDashboard` (route `/team-dashboard`) and `TeamSheets` (routes `/my-sheets` and `/team-sheets/:sheetId`) are siblings, not parent/child — both are entered directly from the navbar or from links on each other.

### 4.3 Advisories and standalone pages

```mermaid
flowchart TD
    NewsBoard --> Pagination1["Pagination (common)"]
    NewsBoard --> EmptyState1["EmptyState (common)"]
    NewsBoard -->|"navigate"| AdvisoryDetails
    AdvisoryDetails --> LoadingSpinner1["LoadingSpinner (common)"]
    AdvisoryDetails --> EmptyState2["EmptyState (common)"]
    Filters["Filters<br/>(standalone, own page)"] --> PageHeader1["PageHeader (common)"]
    SheetUpload["SheetUpload<br/>(standalone, own page)"] --> PageHeader2["PageHeader (common)"]
```

### 4.4 Admin area

```mermaid
flowchart TD
    EnhancedAdminDashboard --> CISAReportGenerator
    EnhancedAdminDashboard --> Modal1["Modal (common) - reminder preview"]

    TeamManagement --> TeamProductsModal
    TeamManagement --> TeamMembersModal
    TeamProductsModal --> Modal2["Modal (common)"]
    TeamMembersModal --> Modal3["Modal (common)"]

    TeamSheetSwitcher["TeamSheetSwitcher<br/>(default export: TeamSubmissionsOverview)"] --> TeamSubmissionTable["TeamSubmissionTable<br/>(private, same file)"]
    TeamSheetSwitcher --> PushToTeamModal
    PushToTeamModal --> Modal4["Modal (common)"]

    CustomAdvisoryUpload --> Modal5["Modal (common) - advisory composer"]
    CustomAdvisoryUpload --> Pagination2["Pagination (common)"]
    CustomAdvisoryUpload --> EmptyState3["EmptyState (common)"]

    AdminUserManagement
    AllEntriesView
    AdminTeamSheetView --> NotificationPanel2["NotificationPanel (common)"]
```

`AdminTeamSheetView` is the only admin page besides the navbar that embeds its own `NotificationPanel`, so an admin viewing a team's live sheet doesn't have to scroll back to the navbar to see new notifications.

---

## 5. Services, hooks and utilities reference

### `services/api.js`

The shared axios instance every other service imports. Base URL from `REACT_APP_API_URL`, falling back to `http://localhost:3000/api`. Request interceptor attaches `Authorization: Bearer <token>` from `localStorage`. Response interceptor: on any `401`, clears `token`/`user` from `localStorage` and hard-navigates to `/login` (`window.location.href`).

### `services/authService.js`

| Function | Purpose |
|---|---|
| `login(email, password)` | Bare `axios` call (not `apiClient`) to `POST /users/login` — deliberately bypasses the 401 interceptor so a failed login shows an inline error instead of redirecting. Stores `token` and `user` in `localStorage` on success. |
| `verifyToken()` | Calls `GET /users/profile` to confirm the stored token still resolves to an active user. |
| `logout()` | Clears `token` and `user` from `localStorage`. |
| `getCurrentUser()` | Reads and parses the `user` object out of `localStorage`. |

### `services/userService.js`

Wraps the `/admin/users` endpoints: `getAllUsers`, `createUser`, `updateUser`, `deleteUser`, `assignSheetToUsers`, `getUserPermissions`, `updateUserPermissions`.

### `services/sheetService.js`

The largest service — wraps sheet, sheet-entry and team-response endpoints: `uploadSheet`, `getAllEntries`, `getEntryById`, `filterEntries`, `getStatistics`, `updateEntry`, `updateTeamResponse`, `updateStatusAndComments`, `saveTeamResponseDraft`, `deleteEntry`, `getMyTeamSheets`, `startTeamSheet`, `unlockTeamSheet`, `submitTeamSheet`, `getSheetEntries`, `getTeamSheetData`, `getEditedEntries`, `getAllSheets`, `getSheetByTeams`, `getSheetForTeam`, `getAllSheetsWithTeamStatus`, `deleteSheet`, `getAdminTeamSheetData`, `pushSheetToTeam`, `getActiveTeams`.

### `services/vendorProductService.js`

Exports two objects, not one: `vendorService` (`getAllVendors`, `createVendor`, `updateVendor`, `deleteVendor`) and `productService` (`getAllProducts`, `getProductsByVendor`, `createProduct`, `updateProduct`, `deleteProduct`).

### `services/customAdvisoryService.js`

| Function | Purpose |
|---|---|
| `accessAdvisoryDocument(advisory)` | Shared open/download logic for the News Board and admin table. A URL-only advisory opens `window.open()` synchronously (so popup blockers see it as a direct click result) then separately fires the tracking hit with `redirect: 'manual'`. A file advisory is fetched as a blob and saved via a synthetic `<a download>` click. |
| `uploadAdvisory` / `updateAdvisory` | Multipart `POST`/`PUT` to `/custom-advisories`. |
| `getAllAdvisories` / `getAdvisoryById` / `trackView` / `deleteAdvisory` | Thin wrappers over the matching endpoints. |

### `services/cisaReportService.js`

A class (`CISAReportService`), instantiated once as the default export. `previewAdvisories(month, year, page, pageSize)`, `generateReport(month, year)` (downloads the `.xlsx` blob via a synthetic link click), `getMonthName`, `getMonthOptions`, `getYearOptions`. Also defines a module-level helper, `extractBlobErrorMessage`, to read the JSON error message back out of a failed `blob`-typed response (axios puts it in `error.response.data` as an unparsed `Blob` when `responseType: 'blob'` is set).

### `hooks/useNotifications.js`

Single source of truth for notification state, shared by the one `NotificationPanel` component. Polls `GET /notifications` and `GET /notifications/unread-count` every 30 seconds. `checkPatchingReminders(forceCheck)` calls `POST /notifications/check-patching-reminders` at most once per calendar day (tracked via a `lastPatchingReminderCheck` `localStorage` key) unless `forceCheck` is passed. Returns `{ notifications, unreadCount, loading, refreshing, error, fetchNotifications, refresh, markAsRead, markAllAsRead }`.

### `utils/helpers.js`

Generic, stateless helpers grouped by concern: date formatting (`formatDate`, `formatDateTime`), risk/status badge class lookups (`getRiskColor`, `getRiskBadgeClass`, `getStatusBadgeClass`), file helpers (`formatFileSize`, `getFileExtension`, `isValidFileType`), string helpers (`truncateText`, `capitalizeFirst`), array helpers (`sortArray`, `filterArray`), validators (`isValidEmail`, `isValidCVE`), `localStorage` wrappers, `getErrorMessage` (normalizes any thrown error/axios error into a display string), and `downloadAsCSV`.

### `utils/responseRules.js`

The single definition of the team-sheet-response form's field-cascade rules, extracted from `TeamSheetEditor` so the rules can be read (and reasoned about) independently of the form's rendering code.

| Function | Purpose |
|---|---|
| `isFieldDisabledWhenNotDeployed(responses, entryId, fieldName)` | True if `fieldName` should be disabled because that entry's `deployed_in_ke` is `'N'`. |
| `applyFieldChange(previousResponse, field, value)` | Returns the next response object for a single field edit, applying the same cascading clears the form has always had — e.g. setting `deployed_in_ke` to `'N'` blanks/marks every dependent field `N/A`; un-checking `vendor_contacted` clears its contact date; moving `current_status` out of an active state clears `implementation_date`. |

### `utils/sheetSort.js`

The sort model for the entries table in `TeamSheetEditor`, extracted for the same reason as `responseRules.js`.

| Export | Purpose |
|---|---|
| `RISK_RANK`, `DEPLOYED_RANK`, `STATUS_RANK` | Ordering tables used to sort otherwise-non-alphabetic columns (risk level, deployed Y/N, status) meaningfully. |
| `getSortableValue(entry, column, responses)` | Extracts the comparable value for one entry/column pair. Columns backed by in-progress edits (`deployed`, `impl_date`, `status`) read from the live `responses` state rather than the original entry, so sorting reflects what the user is actually typing. |
| `sortEntries(entriesToSort, sortConfig, responses)` | Sorts a full entry list by `sortConfig.column`/`.direction` using the above. |

---

## 6. Component reference

### 6.1 Auth

| Component | Purpose |
|---|---|
| `Login` | Email/password form. On success, calls `onLogin(user)` (lifts the user up to `App`) and navigates to `/dashboard` or `/team-dashboard` by role. Also renders the light/dark theme toggle when logged out. |
| `ChangePassword` | Self-service password change form (`PUT /password/change`, 6-character minimum, client-side match/reuse checks before submit). Rendered inline in `App.js` in place of the routed content, not as its own route. |
| `ProtectedRoute` | `{ user, roles, children }` → redirects to `/` if `user` is missing, or if `roles` is given and `user.role` isn't in it. |

### 6.2 Layout

| Component | Purpose |
|---|---|
| `AppNavbar` | Top nav bar. Renders a different link set depending on `user.role` (admin vs. team member), plus the theme toggle, `NotificationPanel`, and a user-menu dropdown (Change Password / Logout). |

### 6.3 Dashboard

| Component | Purpose |
|---|---|
| `TeamDashboard` | Team member landing page (`/team-dashboard`). Greeting, a completion-percentage hero, a stat rail, a tabbed/filterable list of the team's sheets, and `DashboardBulletin` in a side rail. |
| `DashboardBulletin` | Fetches the 3 newest custom advisories and renders them as a compact timeline; links out to the full News Board. |

### 6.4 Admin

| Component | Purpose |
|---|---|
| `EnhancedAdminDashboard` | Admin landing page (`/dashboard`). Metric cards, a risk-level pie chart and a per-team advisory bar chart (Chart.js), sheet-progress rings, recent sheets, top vendors/products, and a Quick Actions panel. Owns the two-step reminder-email flow: `handlePreviewReminders` (dry run) opens a `Modal` showing exactly who would be emailed before `handleConfirmSendReminders` actually sends. Auto-refreshes every 30s and on window focus. |
| `CISAReportGenerator` | Month/year picker that previews (`previewAdvisories`) or generates-and-downloads (`generateReport`) a CISA advisory Excel report. Embedded inside `EnhancedAdminDashboard`, toggled by its "CISA Reports" quick action. |
| `AdminUserManagement` | Full user CRUD table (`/admin/users`). Create-user form, per-row activate/deactivate, password reset to a fixed default, delete (admin accounts are exempt from delete/reset in the UI). |
| `TeamManagement` | Per-team stat cards (entries total/completed/pending) plus a user→team assignment panel. Opens `TeamProductsModal` and `TeamMembersModal` per team. |
| `TeamProductsModal` | Manages one team's product/vendor list: bulk Excel/CSV import, manual single-product add, inline edit, delete. This list drives which advisories are routed to the team. |
| `TeamMembersModal` | Read-only list of a team's members (name, email, role badge). |
| `TeamSheetSwitcher` | File's default export is `TeamSubmissionsOverview` (`/admin/team-sheets`) — one card per sheet, each embedding a `TeamSubmissionTable` (private component in the same file) showing every team's status/entry-count/last-updated for that sheet, with a link into `AdminTeamSheetView` per team and a `PushToTeamModal` launcher. |
| `PushToTeamModal` | Assigns a sheet directly to one user (which also ensures the sheet is assigned to that user's team) via `userService.assignSheetToUsers`. |
| `AdminTeamSheetView` | Live per-team, per-sheet response table (`/admin/team-sheets/:sheetId/:teamKey`). Client-side filters (risk, deployed, vendor-contacted, search), an unlock-sheet action for completed assignments, and a 30-second auto-refresh poll — see [§8](#8-known-inconsistencies) for why its "real-time" indicator is misleading. |
| `AllEntriesView` | Cross-team, cross-sheet entry table (`/admin/all-entries`) with summary stat cards and client-side filters (deployed/status/site). |
| `CustomAdvisoryUpload` | CRUD console for News Board bulletins (`/admin/custom-advisories`): searchable/paginated table, stat cards, and a `Modal`-based composer form for create/edit (multipart, supports a file attachment or a reference URL). |

### 6.5 Team sheets

| Component | Purpose |
|---|---|
| `TeamSheets` | Tabbed/searchable list of the team's assigned sheets (`/my-sheets`, also reachable at `/team-sheets/:sheetId`). Actions per row: Start (assigned→in_progress), Select & Edit, or (once completed) View Responses / Update. |
| `TeamSheetEditor` | The main data-entry form (`/team-sheets/:sheetId/edit`). Loads team-scoped sheet data, keeps one response object per entry in local state, and auto-saves each field edit 400ms after the user stops typing (debounced per entry via a ref-held timeout map, so a fast edit series cancels its own predecessor rather than racing it). Also opens the app's one `EventSource` connection to receive live edits from teammates. Supports "Edited Only" display mode and a highlight-and-scroll deep link (`?highlight_entry=`) from notifications. |
| `EntryRow` | One `<tr>` of the entries table — extracted from `TeamSheetEditor` (which was carrying this render inline). Renders all 13 columns' inputs and the show/hide-when-not-deployed logic; delegates every edit back up via `onResponseChange(entryId, field, value)`. |

### 6.6 Advisories

| Component | Purpose |
|---|---|
| `NewsBoard` | Public advisory feed (`/news-board`): search, sort (newest/oldest/most-viewed), a featured hero card on the unfiltered first page, a paginated grid, and (admin only) engagement stat cards. |
| `AdvisoryDetails` | Single advisory page (`/news-board/:id`). Tracks a view exactly once per navigation on mount (guarded against React 18 StrictMode's dev-only double-invoke via a ref), and offers the download/reference-link action. |

### 6.7 Standalone pages

| Component | Purpose |
|---|---|
| `Filters` | One-off advanced search page (`/filters`): month/year/risk/deployed/vendor/source/CVE/site fields, posted to `sheetService.filterEntries`, rendered as a results table. |
| `SheetUpload` | Admin sheet upload page (`/upload`): month/year + file picker, uploads and auto-distributes to every team in one call, plus a management table of previously uploaded sheets (each deletable) and a "Delete All Entries" danger-zone action gated by a confirmation token the backend requires. |

### 6.8 Common (shared building blocks)

| Component | Purpose |
|---|---|
| `Modal` | The one dialog shell every admin modal is built on (or is being migrated onto). Rendered through a React portal to `document.body` — necessary because an ancestor element carries a permanent CSS `transform` from a `both`-fill-mode animation, which would otherwise make that ancestor the containing block for `position: fixed` and clip the dialog. Closes on `Escape` or (optionally) an overlay click. |
| `TagInput` | Free-text chip input (used for a response's deployment `sites`). Enter/comma commits the current draft as a chip; Backspace on an empty draft pops the last chip. |
| `Pagination` | Compact page-number list with `…` gaps, e.g. `1 … 4 5 [6] 7 8 … 20`. |
| `LoadingSpinner`, `EmptyState`, `PageHeader` | Presentational-only shared primitives that replaced several near-duplicate hand-rolled versions across pages. |
| `NotificationPanel` | Bell icon + dropdown, backed by `useNotifications`. Shared by both navbar variants (and separately embedded in `AdminTeamSheetView`) — replaced two previously near-duplicate ~450-line implementations. |

---

## 7. Sequence diagrams

### 7.1 Login

```mermaid
sequenceDiagram
    actor User
    participant Login
    participant AuthSvc as authService
    participant Axios as bare axios
    participant LS as localStorage
    participant App
    participant Backend as POST /api/users/login

    User->>Login: submit email + password
    Login->>AuthSvc: login(email, password)
    AuthSvc->>Axios: POST /users/login
    Axios->>Backend: credentials
    alt invalid credentials
        Backend-->>Axios: 401 { error }
        Axios-->>AuthSvc: throws
        AuthSvc-->>Login: throws error.response.data
        Login->>Login: setError(message)
    else valid
        Backend-->>Axios: 200 { token, user }
        Axios-->>AuthSvc: { token, user }
        AuthSvc->>LS: setItem token, user
        AuthSvc-->>Login: { token, user }
        Login->>App: onLogin(user)
        App->>App: setUser(user)
        Login->>Login: navigate('/dashboard' or '/team-dashboard')
    end
```

### 7.2 Team sheet editing: auto-save and live sync

```mermaid
sequenceDiagram
    actor Member as Team member A
    participant Editor as TeamSheetEditor
    participant Rules as responseRules.applyFieldChange
    participant SheetSvc as sheetService
    participant Backend
    participant SSE as EventSource
    actor Other as Team member B (same sheet)

    Editor->>Backend: getTeamSheetData(sheetId, teamId)
    Backend-->>Editor: sheet + entries + responses
    Editor->>SSE: open /api/sse/subscribe?token=...

    Member->>Editor: edits a field (e.g. current_status)
    Editor->>Rules: applyFieldChange(prevResponse, field, value)
    Rules-->>Editor: next response (with cascading clears applied)
    Editor->>Editor: setResponses(...), reset 400ms debounce timer for this entry
    Note over Editor: further edits to the same entry within 400ms<br/>cancel and replace the pending save
    Editor->>SheetSvc: saveTeamResponseDraft(responseId, responseData)
    SheetSvc->>Backend: PUT /team-responses/responses/:id/draft
    Backend-->>SheetSvc: updated response
    SheetSvc-->>Editor: setLastSaved(now)

    Other->>Backend: edits the same sheet elsewhere
    Backend->>SSE: broadcastToAdmins(...) event (admins only - see BACKEND.md §8)
    SSE-->>Editor: onmessage: entry_updated / team_response_updated
    alt update was made by someone else
        Editor->>Editor: merge into responses state
    else update was made by this same user
        Editor->>Editor: ignored (avoids clobbering in-flight local edit)
    end
```

Because the backend only ever broadcasts to admin connections (see [BACKEND.md §8](./BACKEND.md#8-known-inconsistencies)), the `onmessage` branch above only actually fires for a team member if an admin happens to be the "other" editor — two ordinary team members editing the same sheet do not currently see each other's changes live.

---

## 8. Known inconsistencies

| Area | Issue |
|---|---|
| "Real-time" indicator on `AdminTeamSheetView` | The `sseConnected` state is hard-coded `false` and never updated — the component only ever polls every 30 seconds. Its "Real-time: Disconnected" label is therefore always shown, even though the page is refreshing correctly. `TeamSheetEditor` is the only component that actually opens an `EventSource`. |
| Dead link in `SheetUpload` | `handleViewEntries` navigates to `/entries`, which is not a route declared in `App.js` (the actual admin entries page is `/admin/all-entries`). Clicking "View Uploaded Entries" after a successful upload lands on the catch-all redirect instead of the entries list. |
| `PUT /password/admin-change` has no frontend caller | The backend exposes an 8-character-minimum admin password-change endpoint (see [BACKEND.md §6.2](./BACKEND.md#62-password--apipassword)), but no component in this codebase calls it — `ChangePassword.js` always uses the 6-character-minimum `/password/change` endpoint, for admins and team members alike. |
| `TeamSheetSwitcher.js` file/export name mismatch | The file is `TeamSheetSwitcher.js` and is imported under that name in `App.js`, but the component defined and exported from it is named `TeamSubmissionsOverview`. Harmless, but a `grep` for "TeamSheetSwitcher" as a component name will find nothing. |
| No shared team/product service | `TeamManagement`, `TeamProductsModal`, `AdminUserManagement` and `PushToTeamModal` all call `apiClient` directly for team/role/permission endpoints instead of going through a `teamService.js` — `services/` has no file for those resources, unlike every other backend resource. |
