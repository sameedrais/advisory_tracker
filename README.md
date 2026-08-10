# Advisory Tracker

A full-stack web application for tracking, distributing, and closing out security advisories across operational teams — built for K-Electric's monthly patch-advisory workflow.

Each month, an admin uploads a spreadsheet of vendor security advisories. The app automatically fans it out to every operational team, each team records its own patching status per advisory (deployed? patched? compensatory controls?), and admins get a live, filterable view of where every team stands — plus dashboards, CISA advisory scraping, a public "News Board" for ad-hoc bulletins, and email reminders for anything overdue.

---

## Contents

- [What it does](#what-it-does)
- [Tech stack](#tech-stack)
- [Architecture](#architecture)
- [Documentation](#documentation)
- [Getting started](#getting-started)
- [Repository layout](#repository-layout)
- [How to contribute](#how-to-contribute)

---

## What it does

| Capability | Summary |
|---|---|
| **Monthly sheet workflow** | Admin uploads an Excel/CSV of advisories → the app auto-distributes it to every active team → each team fills in its own status (deployed in KE, vendor contacted, compensatory controls, patching dates) → admin gets a live per-team completion view and can export the compiled result. |
| **Role-based access control** | Two roles (`admin`, `team_member`), a normalized role→permission table plus a per-user override table, and every route enforcing both authentication and permission checks server-side. |
| **Team-scoped data isolation** | A team only ever sees and edits its own responses; every ownership check is enforced in the API, not just hidden in the UI. |
| **Custom advisories / News Board** | Admins can publish standalone security bulletins (file attachment or reference link) to a public feed, with view/download tracking. |
| **CISA advisory reports** | Scrapes official CISA advisories for a given month/year and generates a ready-to-fill Excel report. |
| **Dashboards** | Risk-level breakdowns, per-team advisory relevance (scoped to each team's actual product inventory), sheet completion progress, and vendor/product insights. |
| **Notifications & reminders** | In-app notifications plus admin-triggered digest emails for overdue sheets and overdue patching. |

## Tech stack

| Layer | Technology |
|---|---|
| Frontend | React 18, React Router 6, Bootstrap 5, Chart.js (`react-chartjs-2`), Axios, React Toastify — built with Create React App |
| Backend | Node.js, Express 4, Knex.js query builder, JWT (`jsonwebtoken`, HS256), bcrypt |
| Database | PostgreSQL |
| File handling | Multer (uploads), `xlsx` (Excel parse/generate) |
| External integrations | Puppeteer + Cheerio (CISA advisory scraping), Nodemailer (email digests) |
| Real-time | Server-Sent Events (admin live updates) |
| Security middleware | Helmet, CORS, `express-rate-limit` |

## Architecture

```mermaid
flowchart LR
    Browser["Browser<br/>React SPA"]

    subgraph Server["Node.js / Express API"]
        API["REST API<br/>/api/*"]
        SSE["SSE endpoint<br/>live admin updates"]
    end

    DB[("PostgreSQL")]
    Disk[("Uploaded spreadsheets<br/>on disk")]
    SMTP[("SMTP server<br/>reminder / notification emails")]
    CISA[("cisa.gov<br/>scraped via Puppeteer + Cheerio")]

    Browser <-->|"HTTPS + JWT"| API
    Browser <-.->|"EventSource"| SSE
    API --> DB
    API --> Disk
    API -.->|"nodemailer"| SMTP
    API -.->|"on-demand scrape"| CISA
    SSE -.-> API
```

The frontend is a single-page app with no global state library — a JWT and the logged-in user are kept in `localStorage`, and every request carries `Authorization: Bearer <token>`. The backend re-validates that token against the database on every request (not just the token signature), so a deactivated or role-changed user loses access immediately rather than at token expiry.

## Documentation

| Document | Covers |
|---|---|
| [`docs/BACKEND.md`](docs/BACKEND.md) | Folder structure, architecture, full database ER diagrams, every service/model/middleware, the complete API reference, and sequence diagrams for the core flows. |
| [`docs/FRONTEND.md`](docs/FRONTEND.md) | Folder structure, route map, component hierarchy by feature area, every service/hook/utility, and sequence diagrams for login and live editing. |
| [`SETUP.md`](SETUP.md) | Step-by-step guide to running the app from a fresh clone: prerequisites, database setup, environment variables, migrations/seeds, starting both servers, and troubleshooting. |

Both `docs/BACKEND.md` and `docs/FRONTEND.md` were written directly from the current source and database schema, including a "Known inconsistencies" section in each that documents real gaps and rough edges honestly rather than glossing over them.

## Getting started

Full instructions — including PostgreSQL setup, environment variables, migrations, and troubleshooting — are in [`SETUP.md`](SETUP.md). Short version, once you already have Node.js 18+ and a running PostgreSQL instance:

```bash
git clone https://github.com/sameedrais/advisory_tracker.git
cd advisory_tracker

# Backend
cd backend && npm install
cp .env.example .env        # then set DB_PASSWORD and JWT_SECRET
npm run migrate && npm run seed
npm run dev                 # http://localhost:3000

# Frontend (in a second terminal)
cd frontend && npm install
cp .env.example .env
npm start                   # http://localhost:3001
```

Default login after seeding: `admin@advisorytracker.com` / `admin123` — change it after first login.

## Repository layout

```
advisory_tracker/
├── backend/          Express API, migrations, seeds, services (see docs/BACKEND.md)
├── frontend/          React SPA (see docs/FRONTEND.md)
├── docs/               Architecture and API documentation
├── SETUP.md            Fresh-clone setup guide
└── README.md          You are here
```

## How to contribute

1. **Read the docs first.** [`docs/BACKEND.md`](docs/BACKEND.md) and [`docs/FRONTEND.md`](docs/FRONTEND.md) exist so you can understand a subsystem before changing it — including its documented known issues, so you don't accidentally "fix" something that's intentional (or re-discover something that's already tracked).
2. **Follow `SETUP.md`** to get a working local environment before making changes.
3. **Branch off `main`** with a descriptive branch name, and keep commits focused — one logical change per commit, with a message that explains *why*, not just *what*.
4. **Match the existing patterns.** Routes stay thin (guards only), controllers parse/shape requests, services hold business logic and database access, and models are simple per-table query wrappers — new code should follow the same split rather than introducing a new pattern.
5. **Update the docs in the same PR** if you change an API response shape, add a route, or alter the database schema — `docs/BACKEND.md` and `docs/FRONTEND.md` are only useful if they stay accurate.
6. **Test the actual flow, not just the code.** For a backend change, hit the endpoint and check the response shape. For a frontend change, click through the affected page in both the admin and team-member roles before opening a PR.
7. **Open a pull request** with a clear description of what changed and why, and reference the docs section(s) it affects, if any.

If you find a bug or a gap between documented and actual behavior, please open an issue — or check the "Known inconsistencies" table at the end of `docs/BACKEND.md` / `docs/FRONTEND.md` first, since it may already be documented.
