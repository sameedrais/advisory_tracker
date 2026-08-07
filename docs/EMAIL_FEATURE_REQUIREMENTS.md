# Email Notification Feature — Requirements Gathering

**Purpose:** Questions to bring to the meeting with the organization's email/infra team, so the Advisory Tracker's automated email notifications can be built on real infrastructure instead of assumptions. Fill in answers inline (under each **Answer:** line) and send this back.

**Requested triggers (from management):**
1. A monthly sheet is overdue — a team has not started their assigned sheet.
2. A team member set a patching estimated date, and patching is still not done 5 days after that date.
3. An advisory has been sitting in "in progress" status for too long.

---

## Current State (context — no action needed, just background for the meeting)

- The app already has an `EmailService` (nodemailer) with a few HTML templates built (entry update, welcome, sheet submission, sheet unlock, team assignment) — the plumbing for *sending* an email exists.
- It is currently configured against a **personal Gmail account with an app password**, not a corporate mailbox. This almost certainly needs to change before this goes to production — Gmail has daily send-volume caps, no DKIM/SPF alignment with the company domain, and ties deliverability to one person's account.
- There is **no scheduler running in the app** (no cron library, nothing in `server.js`). Two draft reminder scripts exist (`scheduled_patching_reminder.js`, `implementation_reminder.js`) but nothing currently triggers them automatically.
- Data available today: sheets have a `due_date` and `month_year`; team assignments have a status (`assigned` / `in_progress` / `completed`); individual advisory entries have a `current_status` and a `patching_est_release_date`. There is **no stored timestamp for when an entry's status last changed** — needed for trigger #3 — so that's likely a small schema addition on our side, not something to raise with the email team.

---

## 1. Sending Infrastructure

**Q1.1:** Should we send through the corporate SMTP relay, Microsoft 365/Exchange Online, or a transactional email provider (SendGrid, Amazon SES, Mailgun, Postmark)?
*Why: determines the nodemailer transport config and whether we need an external account/API key at all.*
**Answer:**

**Q1.2:** Is there (or can there be) a dedicated service mailbox for this app (e.g. `advisory-tracker@ke.com.pk` or a no-reply address), rather than a personal account?
*Why: personal-account sending is what's in place today and is not viable long-term — need an owner and a real mailbox.*
**Answer:**

**Q1.3:** What are the connection details — host, port, TLS mode (STARTTLS on 587 vs implicit TLS on 465)?
*Why: directly maps to transporter config.*
**Answer:**

**Q1.4:** Does the mail server require our application server's outbound IP to be allowlisted?
*Why: if yes, we need that IP before this will work outside local dev.*
**Answer:**

**Q1.5:** Is basic SMTP auth (username/password) acceptable, or has the tenant disabled it in favor of OAuth2/Modern Auth (common on Microsoft 365)?
*Why: Microsoft has been deprecating basic auth broadly — if OAuth2 is required, this is a materially bigger integration (app registration, token refresh) than a password in `.env`.*
**Answer:**

**Q1.6:** Are there sending rate limits (per minute/hour/day) we need to respect?
*Why: our reminder jobs are batch-style (could try to send many emails at once); we may need to throttle/queue.*
**Answer:**

---

## 2. Deliverability & Domain Reputation

**Q2.1:** Is SPF/DKIM/DMARC already configured for the domain we'll send from, and will it authorize whatever sending method we choose?
*Why: without this, automated emails are likely to land in spam or get rejected.*
**Answer:**

**Q2.2:** Is there an email security gateway (Proofpoint, Mimecast, Microsoft Defender, etc.) that might quarantine or flag automated/bulk mail from this app? Does it need an allowlist entry?
*Why: avoids a launch where every reminder silently disappears into quarantine.*
**Answer:**

**Q2.3:** What "From" display name and address, and what reply-to, should we use?
*Why: consistency with other corporate automated mail, and making sure replies go somewhere monitored (or explicitly nowhere, if no-reply).*
**Answer:**

---

## 3. Recipients & Distribution Rules

**Q3.1:** Should reminders go to each team member's individual corporate email, a team distribution list/shared mailbox, or both?
**Answer:**

**Q3.2:** Should any escalation tier CC or go directly to managers/admins (e.g., overdue sheet reminders visible to team only at first, admin gets looped in after some threshold)?
**Answer:**

**Q3.3:** Is there any case where someone should be excluded (on leave, inactive account, role-based exclusion)? Is there a need for users to be able to opt out, or is this a mandatory compliance notification?
**Answer:**

---

## 4. Scheduling & Job Ownership

**Q4.1:** Is there an existing job scheduler/orchestrator in the org this should register with (Windows Task Scheduler on a specific server, cron on a Linux box, Jenkins, Azure Function timer), or should the app run its own in-process scheduler (e.g. `node-cron`)?
*Why: affects both implementation and who's responsible for the server it runs on.*
**Answer:**

**Q4.2:** What time of day should daily checks run, and in what timezone?
**Answer:**

**Q4.3:** If the scheduled job fails or the mail server is unreachable, who should be alerted, and how (Teams/Slack webhook, a monitoring email to IT, etc.)?
*Why: a silently-failing reminder job is worse than no reminder job — someone needs to know it broke.*
**Answer:**

---

## 5. Escalation Policy (business rules — confirm with your manager/PM as much as the email team)

**Q5.1:** For an overdue monthly sheet — how many days after `due_date` (or after distribution) counts as "overdue"? Should the reminder repeat daily/weekly until started, or send once?
**Answer:**

**Q5.2:** For the 5-day-late patching rule — is 5 days fixed, or should it be admin-configurable? Does it escalate further (e.g., to admin/management) if it's still not done at 10 or 30 days, or is day-5 the only notification?
**Answer:**

**Q5.3:** For "in progress too long" — what's the actual threshold in days? Is this measured from when the entry was first set to "In Progress," or from the advisory's original publish/detection date?
**Answer:**

---

## 6. Content, Branding & Compliance

**Q6.1:** Is there an approved corporate email template (logo, footer, confidentiality/disclaimer text) that all outgoing K-Electric system emails must use?
**Answer:**

**Q6.2:** Is it acceptable to include vulnerability/CVE details and product names directly in the email body, or should emails stay generic ("You have an overdue item — log in to view details") for security reasons, with the specifics only visible after authentication in the app?
*Why: this is a security-advisory tool; some orgs deliberately avoid putting vulnerability specifics in plaintext email.*
**Answer:**

**Q6.3:** What's the production frontend URL these emails should deep-link to, and does the login flow (SSO/AD?) affect how that link should work?
**Answer:**

---

## 7. Auditability, Logging & Environments

**Q7.1:** Do sent notifications need to be logged/archived for audit purposes (who was notified, when, about what), and for how long?
**Answer:**

**Q7.2:** Do we need separate email configuration for dev/staging vs. production, so testing doesn't send real reminders to employees?
**Answer:**

**Q7.3:** Is there a need for a manual kill-switch/pause on automated emails (e.g., during an outage or a company-wide event)?
**Answer:**

---

## Notes / anything else raised in the meeting

