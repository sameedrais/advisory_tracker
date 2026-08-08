# Setup Guide

Advisory Tracker is two separate local servers you run side by side:

- **backend** — Node/Express API + PostgreSQL, port `3000`
- **frontend** — React (Create React App), port `3001`

This guide gets both running from a completely fresh clone. It assumes no
prior context about this project.

## 1. Prerequisites

- **Node.js 18 or newer** (tested with Node 24) and npm. Check with:
  ```bash
  node --version
  npm --version
  ```
- **PostgreSQL 14 or newer**, running locally and reachable on its default
  port (5432). You need the ability to create a new database and know the
  password for a superuser (usually `postgres`).
- A terminal that can run two long-lived processes at once (two terminal
  tabs/windows, or a terminal multiplexer).

## 2. Clone and install dependencies

```bash
git clone <repo-url> advisory_tracker
cd advisory_tracker

cd backend && npm install
cd ../frontend && npm install
cd ..
```

`backend`'s dependencies include `puppeteer` (used to scrape CISA advisory
pages), which downloads a bundled Chromium (~200MB) during `npm install`.
This is the slowest part of installation and needs an unrestricted network
connection - if your machine is behind a proxy or firewall that blocks
this, the install may take a long time or fail; the rest of the app still
works without it (only the CISA-scraping feature needs it).

## 3. Create the database

Connect to Postgres with a superuser and create an empty database. Using
`psql`:

```bash
psql -U postgres -c "CREATE DATABASE advisory_tracker;"
```

You'll be prompted for the `postgres` user's password. (Any GUI tool such
as pgAdmin works too - just create an empty database named
`advisory_tracker`, or whatever name you'll put in `DB_NAME` below.)

## 4. Configure environment variables

Both `backend/` and `frontend/` have a `.env.example` - copy each to `.env`
in the same directory:

```bash
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env
```

Then edit `backend/.env` and set at minimum:

| Variable | What to put |
|---|---|
| `DB_PASSWORD` | The Postgres password you used in step 3 |
| `DB_NAME` | Only if you created the database under a different name |
| `JWT_SECRET` | Any long random string - generate one with `node -e "console.log(require('crypto').randomBytes(48).toString('hex'))"` |

Everything else in `backend/.env.example` (email/SMTP, upload size limits,
bcrypt rounds, ports) has a working default and can be left as-is for local
development. `frontend/.env` needs no changes unless you want the frontend
on a different port.

**Do not skip `JWT_SECRET`.** The app runs with it undefined, but every
login and authenticated request will fail confusingly if it's blank.

## 5. Run migrations and seed default data

```bash
cd backend
npm run migrate
npm run seed
```

`npm run migrate` creates all tables (as of this writing, 48 migrations,
all idempotent - safe to run again if interrupted). `npm run seed` loads
default roles/permissions, the 7 default teams, a starter set of
vendors/products, and one admin account. Seeding is also safe to re-run
(each seed file clears and reinserts its own data, or checks for an
existing row first) - it won't duplicate anything or touch a database
you've already started using.

After seeding, the default login is:

- **Email:** `admin@advisorytracker.com`
- **Password:** `admin123`

Change this password after your first login (there's a "Change Password"
option in the user menu once you're logged in).

## 6. Start the backend

```bash
# from backend/
npm run dev
```

This starts the API on `http://localhost:3000` with auto-reload (nodemon).
Confirm it's up:

```bash
curl http://localhost:3000/health
# {"status":"OK","message":"Advisory Tracker API is running"}
```

If this fails, check the terminal output - the most common causes are the
database not running, wrong `DB_PASSWORD`, or the database from step 3 not
existing yet.

## 7. Start the frontend

In a **second terminal**:

```bash
# from frontend/
npm start
```

This opens `http://localhost:3001` in your browser automatically (or open
it manually). Create React App will ask to use a different port only if
3001 is already taken.

## 8. Confirm everything works end to end

1. Go to `http://localhost:3001` - you should see a login screen.
2. Log in with `admin@advisorytracker.com` / `admin123`.
3. You should land on the Admin Dashboard with stat tiles all showing 0 (a
   fresh database has no sheets yet) and no console errors.
4. Try **Upload** → upload any `.xlsx`/`.csv` file for the current
   month/year. On success it's automatically distributed to all 7 seeded
   teams, and **All Entries** / **Submissions Overview** should show data.

If steps 1-3 work but step 4 doesn't, the core app is fine and the issue is
specific to file upload/processing - check the backend terminal for the
actual error rather than the generic message the UI shows.

## Troubleshooting

| Symptom | Likely cause |
|---|---|
| Backend won't start: `ECONNREFUSED` talking to Postgres | Postgres isn't running, or `DB_HOST`/`DB_PORT` in `backend/.env` don't match your install |
| Backend won't start: `password authentication failed` | `DB_PASSWORD` in `backend/.env` is wrong |
| `npm run migrate` errors on a fresh database | Make sure the database from step 3 actually exists and is empty - migrations assume nothing is already there |
| Login always returns "Invalid token" after apparently succeeding | `JWT_SECRET` is unset/empty in `backend/.env` - set it and restart the backend |
| Frontend loads but every API call fails / shows network errors | Backend isn't running, or `REACT_APP_API_URL` in `frontend/.env` doesn't match where the backend is actually listening |
| Port 3000 or 3001 already in use | Something else is bound to it - stop that process, or change `PORT` in the relevant `.env` (remember to update `REACT_APP_API_URL` too if you move the backend) |
| CISA report generation / preview fails | Needs outbound network access to `cisa.gov` and a working `puppeteer` Chromium install (see step 2) - unrelated to the rest of the app |
| Emails (password reset, reminders) never arrive | Expected without a real SMTP server configured - see the Email section in `backend/.env.example` |

## What's next

- `backend/README.md` has the API endpoint reference and project structure.
- `frontend/README.md` has the frontend component/service overview.
- `backend/scripts/README_PATCHING_REMINDERS.md` documents the optional
  daily patching-reminder script, which isn't needed to run the app and
  isn't scheduled by default - see that file if you want to wire it up as
  a cron job.
