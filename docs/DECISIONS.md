# Decisions

Dated log. Add to the bottom. Do not rewrite history, supersede it.

---

### 001 — Replace the spreadsheet rather than extend it
2026-10-01

The sheet has a hand-typed balance column, five accounts sharing one balance,
twelve months of missing categories, and no exchange rates on USD receipts.
None of these are fixable with more columns.

---

### 002 — One ledger, fund-tagged, instead of two sheets
2026-10-01

The sheet keeps operations and investor spending separate. Accounting-wise that
split is not real: investor money is a liability, and what it buys is ordinary
company expense. The split had also already broken, with investor entries
appearing in the operations sheet.

Transactions carry `fund_source`. Investor reports are a filter, not a
second set of books.

---

### 003 — PKR base currency, rate derived from actual receipts
2026-10-01

All costs are PKR. Foreign receipts land at whatever rate the bank gives after
fees. A fixed or API rate would drift from the bank within a month. We store
the original amount, the PKR actually received, and derive the rate.

---

### 004 — Flutter over React
2026-10-01

Both web and Android were wanted from the start. Flutter gives both from one
codebase. React would mean either two codebases or a responsive web page that
is not an app.

Counted against it: Flutter web cannot support the browser's own Ctrl+F,
because canvaskit and skwasm paint text to a canvas. Mitigated by server-side
search plus the `find_in_page` package.

Risk accepted: if dense ledger views prove painful, only the frontend is
rebuilt. The API and database are unaffected.

---

### 005 — MariaDB, not MongoDB
2026-10-01

Double-entry accounting needs transactions, joins and referential integrity.
MariaDB is also what Hostinger provides as managed storage. MERN was considered
and the M was dropped.

Superseded in part by decision 041: the Hostinger server is MariaDB, not MySQL.
The reasoning above is unchanged.

---

### 006 — MCP server in Node, not Dart
2026-10-01

Dart MCP packages exist (`dart_mcp` from the Dart team, `mcp_dart` third party).
Rejected because the MCP server needs the same database layer, auth and
calculations as the API. In Dart those would be written and maintained twice.
Hostinger also runs Node, not Dart binaries.

---

### 007 — Soft delete only
2026-10-01

Not a preference. Accounting records must stay auditable, so transactions,
invoices and payroll are cancelled, never removed.

---

### 008 — Balances are computed, never stored
2026-10-01

A stored balance is how the spreadsheet drifted. Current balance is the opening
balance plus approved transactions, calculated on request. If this becomes slow
at volume, a cached snapshot with a rebuild command is the fix, not a column.

---

### 009 — Permission checks built now, enforcement later
2026-10-01

Everyone can currently see all salaries. Ahmad wants to restrict this later.
Every payroll endpoint checks `payroll_visible_to_all` from day one even though
it currently passes, because retrofitting permission checks means touching every
endpoint and missing one.

---

### 010 — Financial year July to June
2026-10-01

Matches the Pakistan tax year.

---

### 011 — Official accounting terminology, explained by tooltips
2026-10-01

Supersedes the plain-language approach in the first draft of UI-GUIDE.md.

The interface uses Debit, Credit, Journal Entry, Accounts Receivable and so on.
Every term carries a tooltip written in this company's own terms. Renaming
standard concepts would create a private vocabulary that transfers to no other
accounting software and makes handover harder.

---

### 012 — Posted entries are immutable
2026-10-01

Refines decision 007. Three states that matter: draft is editable, posted is
not, reversed means a reversing entry exists. No one can edit a posted entry,
including admin. Corrections are reversal plus re-entry, with a required reason.

Enforced in the service layer and again by a database trigger, because an
application-level rule is one bad script away from being bypassed.

---

### 013 — Layered validation rather than one blanket rule
2026-10-01

Blocked: unbalanced journal lines, missing category or account, zero or negative
amount, future date, payment with no linked cash transaction, any write to a
posted row.

Warned, proceed after confirming: possible duplicate, unusual amount for the
category, backdated more than 90 days, posting to a closed client.

Flagged for later review: no receipt, thin description, category unusual for
that client.

Warnings must name the specific record they matched against. A warning the user
cannot investigate becomes a warning they dismiss by reflex.

---

### 014 — No period locking for now, table built anyway
2026-10-01

Ahmad chose to keep months open. Acceptable only because decision 012 makes
posted entries immutable, so there is nothing to protect a closed month from.
The `period_locks` table and setting exist unused, so enabling locking later is
configuration rather than a migration.

If entries were editable and months were open, this would have been argued
against.

---

### 015 — Gapless numbering
2026-10-01

Journal entries and invoices draw from a `sequences` table, allocated inside the
same database transaction as the insert. A gap in a numbered series is the first
thing an auditor questions.

---

### 016 — Feature-module architecture
2026-10-01

Both API and app are organised by feature, not by technical layer. Adding a
module means adding a folder, not editing ten shared files.

API: `api/modules/<feature>/` holding routes, service, repository, schema.
App: `app/lib/features/<feature>/` holding data, domain, presentation.

Shared code lives in `core/` and is imported by features. Features never import
from each other directly, only through a documented service interface. This is
what keeps the thing extensible later.

---

### 017 — User-entered exchange rates
2026-10-01

Supersedes decision 003 in part. The user may enter the rate or the PKR figure
and the other is computed. Both are stored with `fx_rate_source`. When a bank
advice is available it wins, so the books still match the bank statement.

---

### 018 — Odoo-style tax engine, rates as data
2026-10-01

Taxes are rows with authority, law reference, kind, rate, adjustable flag,
ledger account and effective dates. Tax rules decide what the form suggests.
Each transaction snapshots the rate it used. Pakistan rates change every
budget, so nothing tax-related is a constant in code.

Research for tax year 2027 found conflicting figures for Section 153 and the
card payment levy. Those seeds are left for the accountant rather than guessed.

---

### 019 — Chart of accounts built for AFRS for SSEs and the FBR return
2026-10-01

There is no FBR-mandated chart. Winibex is a small-sized private company, so
the chart is structured to produce statements under ICAP's Revised AFRS for
Small-Sized Entities, and each account maps to an FBR return head. Export and
local revenue are separate accounts because they are taxed differently.

Rebillable spend posts to an asset (1123), not an expense, so it never touches
profit. Investor money posts to a liability.

---

### 020 — Paid by a person creates a payable
2026-10-01

When someone pays company costs personally, the entry credits a payable to that
person. Reimbursement clears it. The amount owed is computed, not stored. This
replaces the current practice of mixing personal accounts into the company
balance.

---

### 021 — Mandatory receipts by rule
2026-10-01

Required for all client receipts, all foreign currency transactions, all
reimbursement claims, and money out above a configurable threshold. Optional
elsewhere, flagged when missing.

---

### 022 — Riverpod 3 with code generation
2026-10-01

Riverpod 3.2 is stable with riverpod_generator 4. All providers are generated.
Async providers and AsyncNotifier for anything network-backed. Experimental
features such as offline persistence stay out of financial flows.

---

### 023 — Documents generated from data
2026-10-01

Quotation, invoice, payment receipt, payment voucher, salary slip, client
statement. All generated server-side from existing records, never typed
separately. Every generated PDF is kept with a version number.

---

### 024 — Idempotency keys on money-creating requests
2026-10-01

A double tap or a dropped mobile connection must never post the same expense
twice. The client generates a key per form, the server returns the stored
result on repeat.

---

### 025 — Same-person create and approve is allowed but flagged
2026-10-01

With a team of four, strict segregation of duties would block the admin from
recording their own entries. Allowed, always flagged, always visible.

---

### 026 — One theme file, one strings file
2026-10-01

All design values in `app_theme.dart`, all user-facing text in `app_en.arb`
through Flutter's standard gen-l10n. ARB rather than a hand-written Dart
constants file because it handles placeholders and plurals properly and makes
a second language a new file rather than a refactor.

---

### 027 — Ledger-paper visual direction, Onest typeface
2026-10-01

Red ink for negatives, ruled tables, hierarchy-based radius. From three
options (Ledger, Ink and brass, Graphite and petrol), Ahmad chose Graphite and
petrol: near-monochrome with one petrol accent, the most minimal option.

Trade-off accepted: with most of the interface grey, money in and money out
are less visually distinct. Direction must always also be carried by sign,
label or column, never by colour alone, which the UI guide already requires.

Typeface Onest, chosen by Claude at Ahmad's request for a pretty, minimal look.
Seven candidates were checked by opening the font files: all carried tabular
figures. IBM Plex Sans was the most legible but read technical. Inter and Geist
were rejected as the default of nearly every SaaS and developer tool. Onest had
the most open shapes at table sizes.

---

### 028 — Fonts bundled, not fetched
2026-10-01

Runtime font fetching adds latency and can be blocked by the COEP header the
Wasm build requires.

---

### 029 — Single company
2026-10-01

The AOP registered with Qasim in June 2025 was opened by mistake, belongs to the
same business, and is not used. No `company_id` on tables. If a genuinely
separate entity ever needs books, it gets its own database and deployment,
which is simpler and safer for a team of four than multi-tenancy.

Follow-up for the accountant: an unused AOP still registered with FBR may have
nil-return obligations until formally closed.

---

### 030 — ATL rates, decided by whoever the tax is about
2026-10-01

Every tax carries an ATL and a non-ATL rate. The external review proposed
reading Winibex's own ATL status for every rate. That is only right when tax is
deducted from Winibex. When Winibex withholds from a vendor, the vendor's status
decides, checked on the payment date. Each tax line records which party's status
was used and what it was.

---

### 031 — Vendors table
2026-10-01

Missing from the first schema. Needed for withholding rates, NTN and CNIC on the
quarterly s.165 statement, and certificates of tax deducted.

---

### 032 — Accepted from the external review
2026-10-01

Withholding certificate register, quarterly s.165 statement tracking, FBR
return heads table, year-end FX revaluation with reversal, bank reconciliation,
fixed asset register with depreciation runs, cheque register, petty cash imprest,
employee advances recovered through payroll, PDF data snapshots with hashes,
document types on attachments, composite indexes, CHECK constraints, API rate
limiting.

Corrected from the review: tax year 2027 specified services are 7% and 14%, not
6% and 12%. InnoDB already indexes foreign keys, so composite indexes were added
rather than single-column ones.

Rejected: none. Deferred: budgeting, audit log viewer.

---

### 033 — Ten-year retention
2026-10-01

Companies Act 2017 section 220. No purge job on any accounting table. The only
purged table is `idempotency_keys`, after 24 hours.

---

### 034 — Approval model
2026-10-01

Supersedes "Ahmad approves every entry" and decision 025.

- **Owner**: the winibexoffice account. Settings, users, roles, limits. It is
  shared by several people, so it cannot create, approve or reverse
  transactions. Chosen by Claude at Ahmad's request
- **Admins**: named personal logins. Everyone who shares winibexoffice gets
  one. Approve any amount. Own entries auto-approve if enabled
- **Approvers**: Ahmad, Fazal, Maryam. Approve others' entries up to 10,000 PKR
- Non-admin entries always need an approver. Above 10,000 PKR, an admin
- Nobody approves their own entry
- Auto-approved entries carry `approval_method = auto`. No review queue, at
  Ahmad's choice. The marker exists so an investigation can find them

Why the owner cannot transact: Ahmad's stated goal was that everything stays
tracked to a person. A shared account that posts money would defeat that.
Named admin logins give the same instant approval with the person recorded.
---

### 035 — One migration per phase
2026-10-01

A table is created in the migration of the phase that first uses it. Lets the
accountant's review change tax and chart tables before they exist. The
posted-row immutability trigger therefore moves to migration 002, with the
transactions table it protects.

---

### 036 — Roles revised: no approver role, shared owner login approves
2026-10-01

Supersedes decision 034 in part, at Ahmad's choice.

- Roles are owner, admin, staff. Only the owner and admins approve
- The winibexoffice owner login is shared by Ahmad and Maryam and can create,
  approve and reverse transactions. Its own entries post directly
- Maryam has a personal staff login for her own entries. Ahmad uses the owner
  login during the build, then a staff login
- Staff entries need the owner or an admin at any amount. The 10,000 PKR
  approver limit no longer applies

Risk raised and accepted: approvals from a shared login cannot always be tied
to one person, and Maryam can approve her own entry by switching login.
Mitigation: `possible_self_approval` is set silently when the owner login
approves an entry made by a user who shares it.

---

### 037 — Live from 1 July 2026, history entered later
2026-10-01

Supersedes decision 008's "opening balance plus transactions" and open item E.
Books go live on 2026-07-01 with an opening entry of real balances at
2026-06-30. Earlier entries are historical, excluded from live balances until a
merge check shows they reconcile with the opening entry, then the opening entry
is reversed. No row is ever edited to switch history in. `accounts` loses the
`opening_balance` column. Its `opening_date` becomes the earliest permitted
date, 2025-03-01.

---

### 038 — Server-side refresh tokens
2026-10-01

Stateless tokens cannot be logged out or revoked. Refresh tokens are stored
hashed, rotated on every use, and grouped in families so reuse of an old token
revokes the session.

---

### 039 — argon2id, bcryptjs as fallback
2026-10-01

argon2 is a native module and Hostinger gives no SSH to debug a failed build.
Proved with a throwaway deploy in step 0.1. If it fails, bcryptjs, decided
before login is built. With four users, changing later means four password
resets.

Superseded by decision 042.

---

### 040 — Schema additions from the Phase 0 review
2026-10-01

Raised by Claude Code before migration 001 and accepted:
`settings` gets real columns. `categories.main_head` gains `taxation` and
`balance_sheet`. `chart_of_accounts` gains `normal_balance`, `is_header` and
`is_active`. `users` gains `must_change_password` for the owner bootstrap.
`fbr_return_heads` seeds empty until the accountant supplies codes.

---

### 041 — The database is MariaDB 11.8, not MySQL 8
2026-10-01

Checked in phpMyAdmin at the start of step 0.1. Hostinger's managed database
reports `11.8.9-MariaDB-log`. Every document that said MySQL 8 was assuming.

Local development runs MariaDB 11.8 in Docker, the same major version.
Developing against MySQL and deploying to MariaDB would mean finding the differences
in production.

What actually differs, and what it costs us:

- MySQL's `utf8mb4_0900_ai_ci` does not exist. **Wrong, see decision 054.**
  It does exist on Hostinger's MariaDB 11.8.9, which provides the MySQL 8
  collations for compatibility and omits MariaDB's own uca1400 family. The default from MariaDB 11.6 is
  `utf8mb4_uca1400_ai_ci`, which is what we use
- `JSON` is an alias for LONGTEXT, stored as text. So `audit_log.before_json`,
  `audit_log.after_json`, `idempotency_keys.response_json` and
  `generated_documents.source_data_json` must be stringified on write and
  parsed on read. We only ever read them whole, so nothing is lost
- The `->` and `->>` JSON operators are not supported. We do not query inside
  those columns, so this costs nothing
- CHECK constraints and triggers behave the same. Both were tested against the
  real engine in step 0.1 before anything was built on them
- Global `sql_mode` and the server time zone cannot be set on Hostinger, so
  strict mode, UTC and READ-COMMITTED are set per connection when the pool
  opens one

Driver stays `mysql2`, from version 3.23.0, which added MariaDB type support
and runs its own tests against MariaDB.

Source: MariaDB documentation on character sets and collations, and on
incompatibilities with MySQL. Confidence: high, and the behaviour is asserted
by tests in `api/tests/database.test.js` rather than trusted.

---

### 042 — bcryptjs now, argon2id switchable later
2026-10-01

Supersedes decision 039.

argon2 is a native module that has to compile on the server at deploy time.
Hostinger's plan specification says nothing about whether that will work, and
finding out needed a test deploy that was blocking real progress.

Taken: bcryptjs at cost factor 12, which is pure JavaScript and cannot fail to
install anywhere. For four internal users behind a login this is a sound
choice, not a compromise.

argon2id stays available. `api/core/password.js` supports both, and
`verifyPassword` reads which method produced a stored hash from the hash
itself, so switching never locks anyone out. Switching is: install the `argon2`
package, change one line in `.env`. The tests for argon2 are already written
and skip themselves until the package is present.

Decided to switch on, or not, at the first real deploy at the end of Phase 0,
when there are no real passwords to reset either way.

Also settled here: a password over 72 bytes is refused rather than accepted,
because bcrypt silently ignores everything past that point.

---

### 043 — Node's own test runner, no test framework
2026-10-01

Tests use `node --test`, built into Node since version 20. Jest and Vitest were
not added.

Reason: one less dependency to maintain, nothing to break when Hostinger moves
Node version, and no configuration file. The test suite runs against the real
MariaDB container, never a mock, so the thing a framework usually buys us,
mocking, is deliberately unused.

ESLint 9 with flat config and no plugins is the only development dependency.
Two rules in it are about money rather than style: `Math.round` and
`parseFloat` are blocked, because money here is whole paisa and must never
become a decimal.

---

### 044 — supportBigNumbers on every database connection
2026-10-01

Found by a failing test in step 0.1, not by reading documentation.

JavaScript holds whole numbers exactly only up to 9,007,199,254,740,991. The
driver returned a BIGINT above that as a rounded number, changing the last four
digits with no error. Money is BIGINT paisa, so that behaviour is not
acceptable even though Winibex's real figures are around five orders of
magnitude below the limit.

Every connection sets `supportBigNumbers: true`. A value too large to hold
exactly then arrives as exact text instead of a rounded number. Normal amounts
still arrive as ordinary numbers.

The test that caught it stays, so removing the setting fails the build.

---

### 045 — Reserved-word columns renamed, and other schema shaping in migration 001
2026-10-01

Found while writing migration 001. `KEY` is reserved in MariaDB, so a column
named `key` works only if every query quotes it, and one missed quote is a
syntax error months later. Renamed before any data existed:
`settings.key` to `settings.setting_key`, `idempotency_keys.key` to
`idempotency_keys.idempotency_key`.

Also settled while turning the schema into real SQL:

- Timestamps are `DATETIME` holding UTC, not `TIMESTAMP`. TIMESTAMP breaks in
  2038 and silently shifts by session time zone; books are kept ten years and
  some dates are in the future, so neither is acceptable
- `accounts` gained a `coa_id` column. SCHEMA.md said a balance is the sum of
  posted journal lines on the account's ledger code, but no column linked an
  account to that code, so the balance could not have been computed
- A CHECK that an account is not its own parent was removed. MariaDB refuses a
  CHECK that mentions an AUTO_INCREMENT column, and the case cannot arise on
  insert anyway. It moves to the service layer
- Migration 001 uses `CREATE TABLE` without `IF NOT EXISTS`, so re-running it
  fails loudly. The runner, not the file, is what knows a migration is already
  applied

---

### 046 — Migration numbering: seed and bootstrap are their own files
2026-10-01

Reference data (currencies, chart of accounts, categories, settings,
sequences) is migration 002. Company bootstrap (the owner login, the company
profile, the company accounts) is migration 003, created from a template so
the two facts only Ahmad has, the owner email and password hash, are filled in
locally rather than committed. Phase 1's tables therefore become migration 004
and onwards. One migration per phase still holds; seeds are data, not a phase.

Taxes are deliberately not seeded. They wait for the accountant.

---

### 047 — The driver parses JSON columns; do not double-parse
2026-10-01

AGENTS.md, SCHEMA.md and decision 041 all say the `mysql2` driver returns a
JSON column as a string, so the code must parse it. That was true before
`mysql2` 3.23, which added MariaDB type support and now parses the value for
you. We pinned `^3.23.0` for exactly that support and inherited the change.

Four audit and idempotency tests failed on `JSON.parse` of an already-parsed
object. Fixed with one helper, `core/json.js`: `toJsonColumn` always
stringifies on write, `fromJsonColumn` parses only if handed a string. The
code no longer depends on which driver version is installed.

The three documents above are corrected to match.

---

### 048 — API shape: Express 5, token design, hand-written rate limiter
2026-10-01

Settled while building Phase 0's API.

- Express 5. Async route handlers forward a rejection to the error middleware
  on their own, so there is no wrapper around every handler
- Two-token auth. The access token is a short-lived JWT, held only in memory,
  not stored. The refresh token is a long random string; only its SHA-256 hash
  is stored, it rotates on every use, and reuse of a rotated token revokes the
  whole family. A wrong password and an unknown email return byte-identical
  responses, so the login cannot be used to discover which emails have accounts
- The login rate limiter is a small in-memory one in `core/rate-limit.js`, not
  a package. One Node process on Hostinger and four users do not need a shared
  store. It counts failed attempts only, so a normal run of successful logins
  never contributes to a lockout
- Malformed JSON and oversized bodies return 400 and 413, not 500, so the
  server log is not buried under client typos

Packages added, all noted here per the boundary rule: `express`, `helmet`,
`cors`, `cookie-parser`, `zod`, `jsonwebtoken`, `mysql2`.

---

### 049 — Flutter foundation: Riverpod 3, go_router, package versions
2026-10-01

The app scaffold. One theme file and one strings file were already decided
(026); this records what the build settled.

- The package versions that actually resolve together today: Riverpod
  (flutter_riverpod, riverpod_annotation) 3.x with riverpod_generator 4.x,
  go_router 18, dio 5, flutter_secure_storage 11, shared_preferences 2. Pinned
  by `flutter pub add`, never by hand
- `custom_lint` and `riverpod_lint` are left out for now. They pin an older
  analyzer than riverpod_generator wants, which blocks resolution. They add
  editor hints only, nothing the build needs, and can return when their
  versions line up
- Two breaking changes from the version jump, fixed in code: Riverpod 3 removed
  `AsyncValue.valueOrNull`, so use `.value`, which now returns null during
  loading and error alike; flutter_secure_storage 11 removed
  `encryptedSharedPreferences`, since Keystore-backed storage is the default
- The refresh token is stored in the Keystore on Android and not stored at all
  on web, where the httpOnly cookie carries it. This is why the API accepts the
  refresh token both in a cookie and in the body
- The API base URL is a `--dart-define`, so the same build points at localhost
  in development and the real domain in production

---

### 050 — Password bootstrap uses a temporary hash, forced to change
2026-10-01

The owner's first password is set by migration 003 as a bcrypt hash of a
temporary password, with `must_change_password = 1`. The real password is set
at first login and never touches a file. Ahmad, Maryam and Fazal are added by
the owner from the UI, so their passwords never pass through SQL at all.

---

### 051 — Step 1.1 corrections: journal number, migration 004, document repair
2026-10-02

Settled with Ahmad before the first line of Phase 1 code. Nothing here is a new
direction. It is the documents being made to agree with each other and with the
database that already exists.

**The owner login can transact.** Decision 036 stands and decision 034 stays
superseded. The role name remains `owner` in the `users` ENUM, because only one
account carries settings, users and roles. Confirmed by Ahmad on 2026-10-02
against a stale instruction that still quoted 034.

**Phase 1 is migration 004.** Decision 046 moved seed data to 002 and company
bootstrap to 003, so the Phase 1 tables shift to 004. Migrations 000 to 003 are
applied, and a number recorded in `schema_migrations` can never be reused.
SCHEMA.md's migration table and one line of the PROGRESS checklist still said
002 and are corrected here.

**`transactions` gains `journal_number`, allocated at posting.** Decision 015
requires gapless numbering but no column existed to hold the number. The
allocation point was the open part, and it is posting, not draft creation. A
rejected or abandoned draft holding a number would leave a permanent hole in
the series, which is the exact failure 015 exists to prevent. Drafts and pending
entries are excluded from every balance and report, so they are not yet part of
the book and do not need a book number. On screen a draft is identified by its
row id. The allocation still happens inside the same database transaction as the
posting, so a failed posting hands the number back.

**`accounts.coa_id` is documented.** Migration 001 built it `NOT NULL`,
`UNIQUE`, `BIGINT UNSIGNED`, with a foreign key to `chart_of_accounts`. Decision
045 recorded why it was added; SCHEMA.md's account table never listed it. One
ledger code per account, so a balance can never belong to two places at once.

**Integer types.** Migration 001 uses `BIGINT UNSIGNED` for every key. SCHEMA.md
said `BIGINT`. Migration 004 must match exactly or its foreign keys cannot be
created. Money columns stay signed.

**The opening entry was blocked by its own rule.** UI-GUIDE.md listed "an
opening or historical entry dated on or after 1 July 2026" as blocked, which
refuses the opening entry itself, since SCHEMA.md dates it exactly 2026-07-01.
Split into two rules: historical entries must be before 2026-07-01, and the
opening entry must be dated exactly 2026-07-01 and may exist only once.

**The driver is `mysql2`, pinned `^3.23.0`.** Confirmed from
`api/package.json`. Decisions 041, 047 and 048 and SCHEMA.md named it
`MariaDB2`, which is not a package that exists. `mysql2` is the correct driver
for a MariaDB server, and 3.23 is the version that added MariaDB type support,
which is the subject of decision 047.

**The MySQL and MariaDB sweep is repaired.** When decision 041 found the server
was MariaDB, the word MySQL was replaced globally across the documents. That
broke every sentence contrasting the two ("MariaDB, not MariaDB"), mislabelled
facts that belong to MySQL (`utf8mb4_0900_ai_ci` is MySQL's collation and does
not exist on MariaDB), and corrupted the driver's package name. Repaired in
DECISIONS 005, 041, 047 and 048, SCHEMA.md, OVERVIEW.md, DEPLOY.md and
PROGRESS.md. AGENTS.md was already correct and is unchanged.

**`riverpod_lint` is not installed.** FRONTEND.md's package table listed it as
though it were. Decision 049 left it out because it pins an older analyzer than
`riverpod_generator` needs. The table now says so.

Rules adopted to stop this recurring are in the Documentation rules section at
the end of this file.

---

### 052 — Phase 1 posting: account, withholding, rounding, and when a migration may be edited
2026-10-02

Settled while building migration 004 and the posting engine. Each item was
found by the database or a test refusing something that should have worked.

**`account_id` is nullable, with a CHECK both ways.** Three legitimate entries
move no company money: one a person paid personally (worked example 1b credits
2114 and touches no company account), the opening entry, which belongs to every
account at once, and a manual journal entry such as depreciation. The journal
lines carry the accounting in all three. `account_id` drives the ledger view and
the balance query, and does not apply. The CHECK requires an account exactly
when `paid_by_type = 'company'` and `entry_type` is `normal` or `historical`,
and forbids one otherwise.

**`transactions.withheld_total`, and the reconciliation rule splits in two.**
The old rule, `amount = gross + tax + charges` for money out, assumed every tax
is taken from Winibex. Tax Winibex withholds from a payee under s.153 or s.149
is held back rather than paid out: paying a vendor 100,000 with 4% withheld
sends 96,000 to the bank and credits 4,000 to 2132. The database would have
refused that entry. `withheld_total` is its own non-negative column, money out
only, and it is the figure the quarterly s.165 statement reports. The rule is
now `amount = gross + tax_total + charges_total - withheld_total` for money out
and `amount = gross - tax_total - charges_total` for money in.

**`entry_type` gains `journal`, `method` gains `card`.** UI-GUIDE requires a
manual Journal Entry screen for depreciation, FX revaluation and year-end
adjustments. Without a type of its own each would have to pretend to be a
normal entry on an arbitrary account. `card` was added because most foreign
payments leave on a card and s.236Y is specifically a tax on card payments, so
`online` was hiding the distinction the tax engine needs.

**Rounding is half away from zero.** 1.5 paisa becomes 2, -1.5 becomes -2.
Chosen over banker's rounding for two reasons: it is what a person doing the
sum by hand produces, so a system figure matches a hand-checked one, and it is
symmetric, so a reversal is exactly equal and opposite with no half paisa left
behind. Banker's rounding suits large statistical runs, which this is not.

**An applied migration may be edited only while every database holding it can
be rebuilt.** Migration 004 was edited twice after being applied locally,
because nothing is deployed and there is no real data. The rule that an applied
migration is never edited exists to protect a database that cannot be rebuilt.
From the first Hostinger deploy onwards, a correction is a new migration,
without exception.

**A reversal is flipped, never recalculated.** `reverseJournalLines` swaps debit
and credit on the stored lines. Recomputing from the form would use today's
exchange rate and today's tax rules, which may both have changed since posting,
and the pair would not net to zero.

**A reversing entry carries no tax or charge breakdown.** Found by a failing
test. For money in, `amount = gross - tax - charges`, so repeating the
original's split does not reconcile. The reversal carries
`gross_amount = amount` with no tax or charge lines, and its journal lines
mirror the original. Consequence for Phase 6: a tax report must exclude tax
lines belonging to entries whose status is `reversed`, or it will overstate what
is reported to FBR.

---

### 053 — Phase 1 build: transfers, validation tiers, and what the database refused
2026-10-02

Settled while building steps 1.5 to 1.12. As with 052, most of these were
found by something refusing to work rather than by being planned.

**A reversed entry still counts towards a balance.** The balance query filtered
`status = 'posted'`, so reversing an entry dropped its lines out of the
balance and the correction counted twice: once by removing the original's
effect, once by adding the reversal's. Both rows stay in the book and cancel
each other, decision 012, so both must be counted. Caught by a test asserting
that a reversal returns a balance to where it was, which no constraint could
have caught because the data was valid and the trial balance still summed to
zero. SCHEMA.md's lifecycle section is corrected.

**Transfers post through 1118 Funds in transit, internal.** SCHEMA.md says a
transfer is two rows sharing `transfer_group_id`; AGENTS.md says every
money-moving row writes balanced journal lines. Both legs posting a full entry
would record the movement twice. Each leg therefore passes through a transit
account: out of the source debits 1118 and credits the source, into the
destination debits the destination and credits 1118. 1118 returns to zero the
moment both land, so a half-finished transfer is visible rather than invisible.
Seeded in migration 002 as a system control account that nothing can post to by
hand, with two categories, Transfer in and Transfer out, which only the
transfer engine selects. A bank fee is a charge on the out leg, which is the
UI-GUIDE exception for legs that do not match.

**Manual journal lines are written once, with the draft, and never rewritten.**
The opening entry and any `journal` entry have no form to derive lines from, so
they are supplied and stored at draft time. The posting path originally deleted
and reinserted them, and the delete trigger from migration 004 refused. It now
validates that they balance and leaves them alone. The rule being enforced in
two places, as decision 012 requires, is what caught the service doing
something it should never have done.

**The merge check compares positions only.** Assets, liabilities and equity.
An opening entry carries what the company held and owed at 30 June, not what it
earned getting there: last year's income and expense are absorbed into equity,
so comparing an income account would report a permanent difference and the
merge could never happen. 3400 is excluded as well, being the balancing figure
with no history behind it.

**Opening balances are supplied on each account's normal side.** A bank holding
500,000 and a director loan of 300,000 are both given as positive figures. The
service reads `normal_balance` to decide the posting side, so nobody has to
think in debits and credits to open the books, and the balancing figure to 3400
is never supplied by a person because it is a consequence rather than a fact.

**Cross-feature calls go through `createDraftWithin` and `approveWithin`.**
Reimbursements, transfers and the opening entry all need to create and post an
entry inside their own database transaction, so a failure in their second half
leaves no orphan payment. Those two exports take a connection instead of
opening one. No module reaches into another's repository, which is the
interface decision 016 asks for.

**The cheque register posts nothing.** It records what was written and whether
it cleared; the money is an ordinary transaction with `method = cheque` linked
to it. Two sets of books would eventually disagree. Whether an uncleared cheque
should sit in 1114 until it clears is a question for the accountant, noted in
CHART-OF-ACCOUNTS.md.

**Vendors are never deleted, only deactivated,** and only the owner or an admin
may add or change one, because `atl_status` silently decides a withholding
rate. A vendor with unknown status gets the non-filer rate and a warning naming
them: guessing the lower rate leaves Winibex owing FBR the difference.

**Validation runs at create and at update, not at posting.** Blocked throws,
warned returns 409 with the matched records named and goes through when the
same request returns with `acknowledged_warnings`, and the acknowledgement is
written to `entry_flags` with who confirmed it. Editing a draft replaces its
warnings and flags, because the old ones described figures that no longer
exist.

**The property test carries a seed.** 150 random operations, with the seed
printed on every run and settable through `PROPERTY_SEED`, so a failure is
reproducible rather than a story about something that happened once. It also
asserts that a refused operation leaves the transaction count, the line count
and the debit total unchanged, which is the only check in the suite that would
catch a half-finished write.

---

### 054 — The first deploy, and the collation that was not there
2026-10-03

A throwaway deploy of `scripts/probe-deploy.js` to api-accounting.winibex.com,
before anything real was uploaded and before a single table was created on
production. It answered five questions and found one problem that would have
stopped migration 001 on its first statement.

**Every table is `utf8mb4_unicode_ci`, not `utf8mb4_uca1400_ai_ci`.** Decision
041 chose uca1400 as the MariaDB 11.6+ default. Hostinger's server reports
`11.8.9-MariaDB-log` and does not have it: 78 utf8mb4 collations, none of them
uca1400, and the server's own default is `utf8mb4_unicode_ci`. The local Docker
`mariadb:11.8` does have it, which is the same develop-here deploy-there trap
decision 041 was written to prevent, arriving from a different direction.

`utf8mb4_unicode_ci` was chosen over `utf8mb4_0900_ai_ci`, which is also
present, because 0900 is a MySQL collation that this MariaDB build provides for
compatibility and another build might not. `unicode_ci` exists everywhere and
is already this server's default, so a table created without an explicit
collation gets the same answer. Sorting differs from uca1400 only in edge cases
of accented and non-Latin text, which does not affect account names, vendor
names or descriptions.

Changed in migrations 001 and 004 and in the tests that assert it, before any
table existed on production. After the first real deploy this would have been a
rebuild of every table.

**Correction to decision 041.** It says MySQL's `utf8mb4_0900_ai_ci` does not
exist on MariaDB. On this server it does. The claim is corrected there and in
SCHEMA.md and DEPLOY.md.

**bcryptjs stays. Open item L is closed.** Hashing takes 295 ms on the real
server and verifying 282 ms, both well under the second that would make a login
feel broken. argon2id would be stronger, but it is a native module, and
decision 042 records that a module failing to compile fails the whole Hostinger
deploy with no readable log. There is no reason to take that risk for 295 ms.

**Confirmed on the real server:** Node 24.20.0, TZ UTC, NODE_ENV production.
MariaDB 11.8.9, the same major version as local. All three session statements
accepted, so strict mode, UTC and READ-COMMITTED apply. A BIGINT past
JavaScript's safe integer limit survives the round trip exactly, which is the
one that silently corrupts money if it fails. Decision 044. UPLOAD_DIR writable
at `/home/u871859756/winibex-uploads` and outside the web root.

**`max_connections` is 2000, not 75.** DEPLOY.md recorded 75 per database user.
The server reports 2000. The pool limit stays conservative regardless, since
the figure is shared and a Node app holding connections open helps nobody.

**`DB_TEST_NAME` is deliberately absent on production.** It names the database
the test suite drops and rebuilds. Set to anything real there, running the
tests would destroy it. Absent beats blank.

---

### 055 — Phase 1 closed: receipts, ledger UI, dashboard, flags, and the live deploy
2026-10-03

Covers everything from the tax engine onward. Phase 1 is built, tested and
deployed. 346 API tests and 62 Flutter tests pass.

**Receipt uploads use multer, storing files outside the web root.** Chosen over
busboy (more code to get wrong) and base64-in-JSON (33% larger, whole file in
memory, and the 1 MB JSON cap would have to rise). Files are written with a
random name, never the uploaded one, so a crafted name cannot choose where a
file lands. The database stores the path relative to UPLOAD_DIR, and reading a
file refuses any path that climbs out of that folder. Hashed with SHA-256 so a
later copy can be proved identical. Kept ten financial years from the entry
date, Companies Act 2017 s.220.

**A payment above receipt_required_above is blocked from posting without a
receipt, not merely warned.** Ahmad's call. The threshold is a setting. The
rule is checked at posting, not at draft, because the photo is usually taken
after the form is filled in. It exempts money in, transfers between the
company's own accounts, the opening entry, manual journals, and reimbursements:
none of those is a purchase and several never have a receipt. A receipt may be
attached after posting, because late evidence beats none.

**The app uses file_picker for attachments.** Chosen over image_picker because
the API accepts PDFs and a bank advice often arrives as one. Note: file_picker
changed its API shape in three consecutive majors (11, 12, 13). Pinned to
^13.1.0, and 13's pickFile returns one PlatformFile with bytes read on demand.
Most of what is written online describes version 11; read the changelog, not a
tutorial.

**The journal preview comes from the server, from the same buildJournalLines
the real posting uses.** The app shows the double entry before the person
commits but never computes it, per AGENTS.md. A preview built by a second code
path would be a second opinion, and the one on screen would be the one nobody
checked. A test asserts the preview and the posted entry produce identical
lines.

**The ledger searches on the server.** The app holds one page, so searching
what it holds would miss everything else. An unsubmitted draft is private to
whoever created it; everything from pending onward is visible to all, because a
ledger that hides posted rows from some people is two different books.

**Nobody approves their own entry under the same login,** and the approval inbox
says so on the row rather than letting someone press approve and get a 403.
Rejecting always carries a reason, which the person who entered it sees.

**The dashboard and flags figures are all the server's.** Nothing is added up in
the app, and after any write the screen asks again rather than adjusting a
number locally.

**Flutter reads the API base URL from a build-time define.** The source keeps a
localhost default; production is passed at build with
`--dart-define=API_BASE_URL=...`, so the same code serves both and nothing in
the repository names the production host.

### 056 — Flags clear themselves when fixed, and can be marked reviewed
2026-10-20

Fixes defect D2 in `docs/PHASE1-TEST.md`: nothing could clear a flag, so "To
review" only ever grew. Ahmad's choice from three options: automatic only,
manual only, or both. Both was recommended and taken.

- **Automatic.** When the cause goes away, the flag resolves itself. Attaching
  a receipt resolves that entry's "No receipt" flag. Recorded as resolved by
  the system, with the time
- **Manual.** The owner or an admin can mark any flag reviewed, with a short
  note saying why. Staff cannot. Who, when and the note are kept
- A resolved flag is never deleted. The review list shows open flags by
  default and resolved ones on request, with who resolved them and why

Also settles defect D1 without a new rule, because UI-GUIDE and decision 021
already say it: "No receipt" is raised only on money out with no receipt.
Money in, transfers, reimbursements, the opening entry and manual journals
never carry it. Money out at or above `receipt_required_above` is already
blocked from posting without one (decision 055), so in practice the flag
marks small payments.

Needs migration 005, adding `resolved_by`, `resolved_at` and
`resolution_note` to `entry_flags`. Decision 052: after the first deploy an
applied migration is never edited, so this is a new file.

### 057 — Defect-fix round before the full Phase 1 test
2026-10-20

Ahmad's choice: fix the defects found while writing `docs/PHASE1-TEST.md`
first, then run the full test, rather than a short confirmation run first.
The defects were found in Claude's copy of the code from the build, so every
fix is made against Ahmad's current files, not that copy.

**Scope.** All code defects: D1 to D10, D12 and D14. The Phase 1 features
with no screen yet (D15) are a later step.

**Dashboard month figures (D11) count real money movement only.** "In this
month" and "Out this month" mean money that entered or left the company's
own accounts. A transfer between two company accounts is left out, because
the company holds the same money afterwards. A reversal cancels its original
on the same side: reversing money in lowers "In", it does not add to "Out".
A cost paid on a personal card is left out, because no company account
moved; the reimbursement that pays the person back is counted, because that
is when the money leaves. With this rule, cash held at the start of the month
plus In minus Out equals cash held now. Ahmad chose "real trading only"; this
paragraph is how Claude turned that into a rule, open to correction.

**Receipts (D13): decision 055 stands.** Only money out at or above
`receipt_required_above` is blocked from posting without a receipt. Money in,
transfers, reimbursements, the opening entry and manual journals are exempt.
Decision 021 is superseded on this point, and UI-GUIDE's receipt table is
corrected to match.

**The business date is Pakistan's (D9).** "In the future", "more than 90 days
ago" and "this month" are judged against today's date in Asia/Karachi, not
UTC. Between midnight and 05:00 the server was refusing today's date as a
future date. Timestamps are still stored in UTC; only the calendar date used
for these checks changes.

### 058 — Defect fixes as built
2026-10-26

The fixes decided in 056 and 057 are built and pass: 373 API tests (370 pass,
3 argon2 skips) and 78 Flutter tests. Settled while building, each Claude's
call and open to correction:

**D4: who sees "Save and post".** The owner, or an admin with
`auto_approve_own`. Every other admin and all staff see "Submit for approval".
This matches the server's rule exactly, so the button never offers what the
server will refuse. `AuthUser.canPostOwnEntries` holds it.

**D3: refusals show the server's words.** A 4xx refusal is shown as the
server wrote it, because it carries the figure that explains it. A missing
answer or a 5xx gets the app's own wording from `app_en.arb`. The server's
messages are already written to be shown, with no SQL or paths in them.

**D7 is checked only when a vendor is named.** Withholding from a vendor with
no NTN or CNIC is refused before anything is saved. Withholding with no vendor
at all is still allowed, because requiring a vendor on every withheld line is
a stricter rule and a separate choice. Open item O.

**A refused posting can be retried as it is, not changed.** The retry reuses
the idempotency key, so a posting refused for a missing receipt, retried
after attaching one, posts the same draft. Changing the entry and pressing
again sends a different body under the same key and is refused. Fixing this
means editing the stored draft, which belongs with the "edit a draft" screen
in D15.

**Flags on a rejected entry stay open.** A rejected entry keeps its "No
receipt" flag in the review count until someone marks it reviewed. Left as
built for the test. Open item N.

**The Phase 1 test guide is rewritten for the fixed code.** Every figure in
`docs/PHASE1-TEST.md` comes from a model of the fixed rules, not from the old
figures adjusted.

**Correction, 2026-10-27.** The paragraph above on retrying a refused posting
is wrong. The server does not refuse a changed body under the same key: it
replays the first result. See decision 059.

---

### 059 — The full Phase 1 test: findings, and how F7 and F2 are fixed
2026-10-27

The full test ran locally on 2026-10-27, all 50 steps. Every balance,
dashboard figure, journal number, status count and flag count matched the
model. It found seven defects (F1 to F7) and seven smaller points (O1 to O7),
listed in PROGRESS.md.

**F7, critical: a changed entry posted the old figures.** After a posting was
refused for a missing receipt, the amount was changed from 6,000 to 6,500 and
saved again. The app said "Saved and posted" and the books recorded 6,000. The
idempotency middleware compares only the user and the endpoint, never the
content, so the second request was answered as a repeat of the first and the
app posted the old draft. Request 6.17e confirmed it from the API alone. The
docs had claimed the server refuses a changed body; they were wrong.

Fixed in two halves, Ahmad's choice in both, the recommended options:

- **Server: refuse it.** Each idempotency key stores a SHA-256 fingerprint of
  the request body. The same key with a different body is refused with a 409
  in plain words. Needs migration 006, one column on `idempotency_keys`
- **App: update the same draft.** When a save fails after the draft exists
  and the person then changes the entry, the app edits that draft, then posts
  it. One entry, with the figures on screen, nothing left behind

**F2: exchange rate and rupees must agree.** An entry stored $500 at rate 280
with 140,250 rupees. Ahmad's choice, the recommended one: refuse and say why
("500 × 280 is 140,000, not 140,250. Correct one of them."), because a
mismatch is usually a typo. The rounding allowed is settled when it is built.

**Order: F7 first, alone,** proven by its own tests and a short re-test,
before the other findings.

### 060 — App fixes from the Phase 1 test: one router, honest errors, one reason dialog
2026-10-27

Small choices made by Claude while fixing F1, F4, F6b, F3, O2, O4 and O5,
under decision 059's order. Open to correction.

- **One MaterialApp.router for the app's whole life.** The splash is drawn by
  the router's builder, once, while the session is restored on launch, and
  never again. A second MaterialApp for the splash is what lost the browser
  address (F4) and the sign-in error (F1)
- **Signing in does not put the session into loading.** Loading means "still
  finding out who is signed in", true only on launch. The button shows its own
  progress. A failed attempt leaves the session signed out, unchanged
- **Three kinds of failure, three messages.** No answer: "Could not reach the
  server. Check the connection and try again." An answer the app could not
  read: its own message, and the real error printed to the console. A refusal:
  the server's words. The entry form keeps "Your entry is kept", which only
  makes sense there
- **The calendar offers 1 July 2026 to today.** Go-live is the first date this
  form records; earlier is history. The server's `books_live_from` stays the
  rule. Typing any date still works, so the server can refuse it with a reason
- **One dialog asks for every short reason,** 480 wide (`AppSizes.dialogWidth`),
  and refuses under three characters in words, as the server does

### 061 — Tax lines and exchange rates are checked; the category picker is searchable
2026-10-27

Fixes F5, F2, O3 and O7 from the full Phase 1 test, in one batch at Ahmad's
request. The choices below are Claude's, open to correction.

**Tax lines (F5).** Each line is refused before anything is saved when its
tax does not exist, is switched off, is not in force on the entry's date
(`effective_from` to `effective_to`), belongs to the other direction
(`applies_to` sales is money in, purchases is money out, both is either), or is
larger than the base it is charged on. Every message names the tax. Changing a
rate stays a data change: close the old row and add a new one (open item P).

**Exchange rate against rupees (F2).** Foreign amount x rate, rounded to the
paisa, must be within PKR 1 of the rupees entered. One rupee covers the
bank's rounding; beyond it the entry is refused with the figure it should be:
"USD 500.00 at 280 is PKR 140,000.00, not PKR 140,250.00. Correct the rate or
the rupees." A bank whose rounding differs by more can be matched by entering
its rate to more decimals, up to six.

**Category picker (O7).** Searchable by name or code, each line code first
("6110  Staff welfare"), sorted by code. Main-head grouping is dropped from
the list; the code order keeps related heads together.

**Plain wording (O3), scope.** Every message the app shows in normal use is
written for a person: server refusals, the idempotency refusal (decision 059),
and the app's own network and unreadable-answer messages (decision 060).
Messages that only a developer can trigger, such as a missing Idempotency-Key
header or a malformed field, stay technical; in the app they would mean a bug,
and F6b now reports those honestly.

### 062 — Open items N, O and O1 decided; the guard script dropped
2026-10-27

Ahmad asked Claude to decide these three. Reasons in one or two lines each.

**N: a rejected entry's flags stop counting.** When an entry is rejected, its
open flags are resolved with the note "Entry rejected". A rejected entry is
not in the books, so its flags describe nothing that needs review. If it is
edited and resubmitted, validation runs again and raises fresh flags.

**O: every tax Winibex withholds needs a vendor.** A tax line with
`deductedBy = us` is refused without a vendor: "Choose who you are paying, so
the tax kept back can be reported under their NTN or CNIC." The quarterly
s.165 statement cannot list a deduction with no payee. This extends the D7
check, which ran only when a vendor was named.

**O1: the tick stays, the separate category goes.** Rebillable spend is
recorded by picking what it really was (for example 5200 Client advertising)
and ticking "Client will pay this back". The tick posts it to 1123 either
way, but the category keeps what kind of cost it was, which the invoice and
the client profit report need later. The "Rebillable client spend" money-out
category is switched off, and "Client advertising spend, absorbed" loses
"absorbed" from its name, since the tick now says which it is. Migration 007.

**The `check-docs.js` guard script is dropped,** at Ahmad's choice: the cost
outweighs the benefit for a four-person team. Documentation rule 7 no longer
applies.

### 063 — People and permissions from the app
2026-10-27

Ahmad asked for people to be added from the app instead of by hand in the
database, by the owner only, with each permission explained in simple words.
The choices below are Claude's, open to correction.

**The office login keeps every right.** Ahmad confirmed decision 036 again:
the shared owner login can create, approve and reverse, because only the
directors use it, never employees. The claude.ai project instructions still
say the opposite and need that line changed by Ahmad.

**Only the owner manages people.** Listing, adding and changing people,
resetting passwords and switching people off are the owner's alone, checked
on the server. Admins approve and move money but cannot change who can do
what. There is only ever one owner, and the owner row cannot be changed from
the screen.

**A new person starts with a temporary password,** at least 10 characters,
given to them in person. They must choose their own at first sign-in, the
same rule as the owner's bootstrap (decision 050). A reset does the same.

**Nobody is deleted, only switched off.** Every entry keeps the name of whoever
made it. Switching someone off blocks sign-in and drops them from the people
picker. Switching off and resetting a password both end every session, so a
leaver's open browser stops working at once.

**The approval limit is typed in whole rupees.** Empty means no limit. Staff
never carry a limit or auto-post; changing an admin to staff clears both.

**The screen lives under Settings.** Settings opens on People for now; other
settings join it later. The wording for each role is in `app_en.arb`.

**"Rebillable to client" becomes "Client will pay this back".** The hint says
what it does in plain words: not counted as our cost, waits as money the client
owes until they pay. Goes with decision 062.

### 064 — Tax and charge lines on the entry form, and six currencies
2026-10-28

D15 batch B. Ahmad chose where the step goes, how charge accounts are picked
and when the payee is asked; the rest is Claude's, open to correction.

**A tax and charges step after Category.** The form is now seven steps:
direction and date, amount and currency, paid from, category, taxes and
charges, receipt, review. By the tax step the server knows the amount, the
account and the category, so its suggestion fits. Ahmad's choice.

**Suggested once, thrown away when the figures change.** The step asks the
server for suggestions when it first opens. Changing the date, direction,
amount, account or category clears the tax lines, and coming back suggests
them again. A tax worked out on an old amount can never be saved with a new
one.

**The app never works out a tax.** A tax added by hand is worked out by the
server (`GET /taxes/suggest?taxIds=`), with the same rate and filer-status
rules as a suggestion. The person may type what was actually taken over a
line; it is sent marked as changed. TAXES.md, principle 4.

**Charges: the usual account, or one the person picks.** Ahmad asked for
both. Left alone, the server uses bank charge 8100, forex fee and card fee
8200, platform fee 5400, other 8100. The person may pick any other cost
account instead; anything that is not an active expense account is refused,
so a fee can never land on the balance sheet.

**The payee is asked in the tax step,** only when a line is kept back from
the payee, from the vendors already added. Choosing one works the taxes out
again at that payee's filer rate. The Vendors screen itself is batch D.
Ahmad's choice.

**Six currencies: PKR, USD, GBP, AED, QAR, EUR.** Switching between two
foreign currencies keeps the figure typed and changes its currency. The rate
box says "Rupees for 1 GBP", and the rupees must still match within PKR 1
(decision 061). The old hint, which said the rate could be left empty, was
wrong: the server needs it.

**The tax module uses Pakistan's date.** Its "today" was still UTC, the D9
mistake in one more place. Fixed with `businessToday()`.

Production holds no taxes yet, so suggestions appear there only once the
accountant's rates are entered (open item P, batch E). Charges and currencies
work everywhere.

### 065 — Moving money, paying back, reversing and the opening balances on screen
2026-10-28

D15 batch C. Claude's choices, open to correction.

**On the Accounts screen, not new menu items.** The owner and admins see
"Move money" and "Pay someone back" there, a top-up hint when petty cash is
below its float, and the list of people the company owes. The owner also sees
"Opening balances". Staff see the accounts only. Every figure on it,
including the suggested top-up, comes from the server.

**Reversing is on the journal panel** of a posted entry, for the owner and
admins, and asks why. The reason shows in the ledger beside the reversal.

**A transfer is reversed whole.** Reversing either leg reverses both,
together, so money is never left half moved in 1118 Funds in transit.

**Two reversals are refused.** A reversal is not reversed again: to put the
original back, it is recorded again as a new entry. The opening entry is
reversed only when history is merged (decision 037); a wrong opening balance
is corrected with a journal entry.

**Paying back picks the costs.** Each ticked cost is paid in full unless the
amount is changed. What is still owed afterwards is the server's figure.

**Opening balances are typed as plain figures,** the way a statement shows
them, grouped as what the company had, what it owed, and share capital. The
server picks the debit or credit side and works out 3400 itself, and the
screen shows the entry read only once posted. `GET /opening-entry` serves the
screen. An overdrawn account cannot be typed as a negative; the screen says
to ask the accountant first.

**A charge line says where it goes,** "Goes to 8200 Forex and card fees",
with the account picker behind "Use another account". Ahmad had no
preference between the options; this was the recommended one. Refines
decision 064.

### 066 — Vendors and the cheque register on screen
2026-10-28

D15 batch D. Ahmad chose where they live; the rest is Claude's, open to
correction. No server change: the endpoints from Phase 1 are used as built.

**Vendors and Cheques each get a menu item,** after Clients. Ahmad's choice
for both. Everyone signed in can read them; the owner and admins add and
change, as the server already enforces.

**A vendor card says what matters for tax, in plain words:** filer,
non-filer or not checked; "check again" when the check is over 30 days old
or never done (the server's flag); and "No NTN or CNIC" for a local vendor,
since tax cannot be kept back from them. A vendor outside Pakistan needs no
NTN and shows no filer status. Empty fields are not sent, so nothing is stored
as an empty string. Clearing an NTN once saved is not possible from the form
yet; the API takes no empty value.

**A vendor is switched off, never deleted,** as decision 053 already says.
Adding or changing one refreshes the payee picker on the entry form.

**The cheque register shows what is outstanding** (the server's sum), filters
by status, and offers only the moves a cheque can make next: issued to
presented, bounced or cancelled; presented to cleared or bounced; bounced to
cancelled. Clearing asks the date from the bank statement. Bouncing and
cancelling ask first. The server enforces the same order.

**A cheque is linked to a payment by picking it** from the posted money out on
the same bank account, searchable. Recording a cheque offers only bank and
cheque accounts.

### 067 — Fixing entries before they post, and the taxes screen
2026-10-28

D15 batch E, the last. Ahmad chose the three things in bold; the rest is
Claude's, open to correction.

**An entry that is not in the books yet can be fixed from Transactions.**
Tapping a draft offers Edit. A submitted entry offers "Take back to fix",
**only to the person who sent it** (Ahmad's choice); an approver who sees a
mistake rejects it instead, with a reason. A rejected entry offers "Fix and
send again", to the person who made it or the owner or an admin. Taking back
and fixing turn it into a draft (`POST /transactions/:id/reopen`); the entry
form opens it, edits that same draft and sends or posts it. A posted entry is
never reopened: it is reversed.

**Why it came back stays visible.** The rejection reason is kept on the row
and shown above the form while it is fixed. The draft's tax lines are opened
as they were saved, by name; changing a figure they depend on suggests them
again, as for a new entry.

**Taxes live in Settings, beside People, owner only** (Ahmad's choice). A rate
is never edited. "New rate from a date" ends the current row the day before
and starts a copy with the new rates, with its rules carried over, in one
database transaction. An entry dated before the change keeps the old rate,
one after it gets the new, and posted entries never move because they
snapshot their rate. "End this tax" closes a tax with no replacement. A new
tax names the ledger account it posts to; percentages only from the screen.

**The screen also sets when each tax is suggested** (Ahmad's choice): money in
or out, any currency, foreign only or rupees only, any account or one type,
any category or one. A rule is switched off, never deleted. A tax with no
active rule says it is never suggested.

**Every change to a tax or a rule is in the audit log,** with the old and new
rates.

### 068 — Ledger codes from Settings, find on this screen, and a test kit fix
2026-10-29

Batch F. Ahmad asked for the three; he chose to build the ledger codes screen
now and to put it in Settings. The rest is Claude's, open to correction.

**No ledger code needs adding after a reset.** Migration 002 puts the whole
chart of accounts back on any fresh database, so the screen is for a code
added later, such as a new expense head the accountant asks for.

**Ledger codes are a third Settings tab, owner only** (Ahmad's choice). A code
is four digits and does not start with 0; its first digit sets the type and
the normal side, as CHART-OF-ACCOUNTS.md describes. It sits under the nearest
heading before it in the same class. An income or expense code can also be
put on the entry form, on by default: a category of the same name is made,
grouped with the other categories of its class. Balance sheet codes never
join the form. A code or a name is never used twice.

**Nothing is deleted, and the system's codes are left alone.** A code is
switched off, and the entries that used it keep it. Built-in codes keep their
name and stay on, because posting, transfers, tax and the opening entry
depend on them. Headings only group and are not changed here. A code stays on
while it holds money, while a company account uses it, or while a current tax
posts to it; the refusal says which. Switching off also takes its categories
off the entry form, and switching back on returns them. A rename carries over
to categories still named as the code was. Every change is in the audit log.

**Find on this screen is built into the app, not a package.** Supersedes the
`find_in_page` package named in decision 004. Ctrl+F (Cmd+F on a Mac), or the
find button in the top bar, opens a bar that highlights every match among the
words the page shows, with Enter and Shift+Enter to step through them and
Escape to close. It reads the text the page has drawn, so the menu, the top
bar, hidden widgets and tabs not showing are never matched. It finds what the
page has built; the search box on Transactions still searches every entry.

**The test kit's flag id.** Steps 8.9a to 8.9c of `phase1-api-tests.http` now
read the id from a request of their own, 8.9, sent just before them, instead
of from 8.8d. The note that sat after 8.8e was being sent as that request's
body and is gone.

### 069 — Settings as a home of cards, headings, and import and export
2026-10-29

Batch G. Ahmad asked for headings, bulk import and export of ledger codes and
taxes, a Settings screen that explains itself, and a taxes screen in plain
words. He chose the four things in bold; the rest is Claude's, open to
correction.

**Settings opens on a home of cards** (Ahmad's choice): People, Taxes, Ledger
codes, and Import and export. Each card says what it is for with a live
summary, such as "3 people can sign in", and opens its own page at its own
address (`/settings/people` and so on), with a way back to all settings. The
tabs are gone.

**Headings can be added, and a code picks its heading** (Ahmad's choice). A
heading groups codes and nothing posts to it. A code or heading sits under a
heading of the same kind (same first digit) that comes before it; left empty,
the nearest such heading is used. The list is indented by heading. Headings
can be renamed and moved, and switched off once nothing under them is on.
Built-in codes and headings keep their name, heading and switch.

**An import shows what it will do, and saves only when confirmed** (Ahmad's
choice). Each row is listed as new, changed, no change or skipped, with the
reason for a skip. Confirming saves every row that can be saved, together: if
one fails, none is kept. Rows are never deleted by an import, and anything
not in the file stays as it is.

**The taxes file carries the rules too** (Ahmad's choice). One row is one tax
with one rule for when the entry form suggests it; rows with the same short
code are one tax with several rules and must agree on everything else. A row
whose rates differ from the tax in force needs a start date after the current
one: it starts a new rate from that day and ends the old one the day before,
as decision 067 requires. With the same or an earlier date it is skipped.
Names, the law section, the return section and notes are only words and change
in place. The rules of a tax in the file are made to match the file: missing
ones are added, others switched off.

**The files are CSV,** which Excel and Google Sheets open and save. Row 1 has
the column names, each with a short hint in brackets; columns are found by
the words before the bracket, so they can be moved. Row 2 is an example; any
row whose first cell starts with "e.g." is never imported. Files are written
as UTF-8 with a byte order mark, so Excel reads them correctly; the page asks
for "CSV UTF-8" when saving. Read and written by `api/core/csv.js`, not a
package. "Download the current list" exports what is there in the same
columns, so the usual way to change many things is export, edit, import.

**Each tax says what it does in a plain sentence,** built from who the tax is
about, which way the money moves, the rates and whether it can be claimed
back: "When we pay someone, we keep back 4% of the payment (8% if they are not
a filer) and pay it to FBR for them. It is not our cost: we only hold it
until it is paid over." Below it, the rate, kind, where it is recorded and
the dates, then when it is suggested. A short box at the top explains filers,
rate changes, rules and that posted entries keep their tax.

### 070 — Open items C, D, F, G and H decided; approval checks cash again
2026-10-29

Ahmad's answers to the open items, and two choices for the next batch.

**C: petty cash keeps approval.** A small petty cash payment by staff still
needs the owner or an admin. Nothing changes.

**F: password only.** No two-step sign-in for now.

**G: a submitted entry is never rejected automatically.** It waits until
someone approves or rejects it.

**D: whether staff see the company's balances is a switch per person.** Owner
and admins always see them. With the switch off, a staff member does not see
cash held, money in and out this month, or account balances, on the
dashboard or the Accounts screen; they still see entries in Transactions.
Ahmad's choice. Staff logins that exist when it is built keep seeing
balances, so nothing changes for them until the owner switches it off.

**H: staff may post their own entries without approval, if the owner allows
it for that person,** with an amount limit or no limit (Ahmad's choice).
Claude's note, given once: an entry nobody else checks is how mistakes reach
the books, so a limit is recommended for staff.

**Approving checks the money again.** Found by Ahmad: the cash check ran only
when an entry was made, so an entry approved days later could take office
cash below zero if cash had been spent in between. At approval, office cash
and petty cash are checked again and the approval is refused, saying what the
account holds now. A bank may go below zero, so the approver is told and can
still approve. Ahmad's choice.

The last three are built in the next batch, H, which needs migration 008.

---

### 071 — Batch H as built: what staff may see and do, and money checked at approval
2026-10-29

Builds decision 070. Supersedes one line of decision 063, "Staff never carry
a limit or auto-post". The choices below are Claude's, open to correction.

**Migration 008.** `users.can_see_balances`, default 0, set to 1 for every
login that exists when it runs, so nothing changes until the owner switches
it off. The two CHECKs that kept a limit and own posting to admins are
replaced by one: a limit is allowed for an admin, or for staff who post their
own entries.

**A new staff member starts with balances hidden.** The switch in Add person
is off by default, like the column. The owner turns it on for someone who
needs it.

**Hidden means the server leaves the figure out.** `/accounts` and
`/accounts/:id` send each balance and the total as null, `/dashboard` sends
cash held and the month figures as null, and `/accounts/petty-cash` is
refused. Each says `balancesHidden`. The app shows a lock and "Hidden" where
a figure would be, one card on the dashboard instead of three, and a line on
Accounts. The accounts are still listed, so the entry form can offer them.
The counts of entries waiting and flags stay.

**No limit is an empty box,** as for an admin's approval limit, not -1. A
staff limit is the biggest own entry posted without approval, compared with
the entry's rupee amount on the server.

**An own entry above the limit is sent for approval, not refused.** The app
tries to post it. When the server answers that it is above the limit, the
same draft is submitted and the person is told why. The app does not compare
the amount itself, because for a foreign entry only the server knows the
rupee figure. The same now happens for an admin who posts their own entries
and has a limit. A line under the button states the limit.

**A staff member who posts their own entries approves nobody else's.** Their
own are recorded as `approval_method = auto`, like an admin's.

**Money is checked again whenever someone approves,** from the approval inbox
or with Save and post. Office cash or petty cash going below zero answers 400
`CASH_BELOW_ZERO` with what the account holds now and what the entry takes,
and the entry stays waiting. A bank going below zero answers 409
`VALIDATION_WARNINGS`; confirming sends `acknowledged_warnings`, and the
confirmation is kept on the entry with who made it. A bank warning already
confirmed when the entry was made is not asked again. Money in, transfers, the
opening entry and manual journals are not checked again.

**Lint is clean again.** Seven lint errors left from earlier batches are fixed
with no change in behaviour: the byte order mark in `core/csv.js` written as
`\uFEFF` instead of the raw character, an unused `ip` argument, and `async`
on functions that wait for nothing.

---

### 072 — Handover: company facts corrected, and the docs made to match what is built
2026-12-11

A new Claude Code session took over on 2026-12-11 and read every document
against the code and against the company's own papers. Ahmad answered its
questions and agreed to one docs-only change. Nothing in the code or the
database changes here.

**PSEB was not renewed.** The certificate ran from August 2025 to July 2026.
No renewal has been applied for. From August 2026 Winibex has no valid PSEB
registration. The `pseb_registered` setting still holds `true` in the
database; that value is out of date. Nothing in the code reads it, so it
changes no figure today. Setting it to false needs a migration and is left
for Ahmad to decide with the tax rows from the research. Whether to renew is
Ahmad's choice.

**The 30-day PSEB expiry warning was never built.** TAXES.md and UI-GUIDE.md
described it as if it existed. Nothing reads `pseb_valid_until` or
`company_profile`, and there is no company profile screen. Both documents
now say it is a plan.

**The directors are Ahmad Ali Khan, Fazal Mohyud Din, Maryam Nawaz and Hammad
Ishfaq Malik.** Adeen Naz is a shareholder only. Confirmed by Ahmad.

**Paid-up capital is PKR 100,000,** paid separately by the five shareholders,
PKR 20,000 each. PKR 1,000,000 is the authorised capital. The documents that
said "paid-up capital up to PKR 1 million" are corrected. Recorded in
PROGRESS on 2026-11-06, now carried into the other documents.

**Hammad's PKR 600,000 stays a loan in 2210 for now.** It is PKR 100,000 and
PKR 500,000, separate from the share capital. Ahmad thinks it may never be
paid back. He was told once that a company can record such money only as a
loan or as payment for new shares issued and filed with SECP. He chose to
keep it as a loan until his accountant friend advises.

**No accountant is formally engaged.** A friend who is an accountant has said
he will help. Open item J stays open.

**The web app is not a wasm build.** The GitHub workflow builds
`flutter build web --release`, and the `.htaccess` it writes forces HTTPS and
falls back to `index.html`, nothing more. DEPLOY.md, OVERVIEW.md, PROGRESS.md
and AGENTS.md described a `--wasm` build with COOP/COEP and cache headers,
which was the first plan and was never what ran. The workflow is the truth.
Moving to wasm later is a separate decision: it needs the COOP/COEP headers
and CORS checked again with them on.

**The temporary owner hash is committed; the real one never was.** Migration
003 holds the bcrypt hash of the temporary bootstrap password from
2026-10-01. The owner changed the password at first sign-in after the reset
of 2026-10-27, so that hash no longer opens anything. Documents that said the
owner hash is "never committed" are corrected. Migration 003 is applied and
is not edited (decision 052).

**AGENTS.md's module list named folders that do not exist.** The dashboard
route is in `modules/accounts/`. Flags, approvals and transfers are in
`modules/transactions/`. That is the intended shape; only the wording was
loose.

**Open item L is closed in the table,** as decision 054 already said. Items I
and J no longer name a phase that is finished.

**Documentation rule 7 is marked dropped,** as decision 062 already said.

**How work is done from now on.** Claude Code edits the files in the repo
folder, runs the API tests, lint, Flutter analyze and Flutter tests, and
commits. It pushes only when Ahmad says "push" at that moment, after any
migration has been applied in phpMyAdmin. No commit carries an attribution
line. Anything Ahmad reads comes in the chat and as a PDF. The copy of the
docs in the claude.ai project is no longer kept; `docs/` in the repo is the
only one.

**Batch H is live.** Migration 008 was applied on production and the code
pushed on 2026-12-11. Ahmad signed in on the live site and saw the new "See
company balances" row on People.

Left alone on purpose, to be settled when the ChatGPT and DeepSeek research
is compared: the small-company limits in CHART-OF-ACCOUNTS.md, the PRA rate
in TAXES.md, the s.154A rows, and how money held by directors is recorded.

Known and not built, each needing Ahmad's choice first: a way to add an
account (the two pass-through accounts exist nowhere yet); a below-zero check
on cheque and pass-through accounts; a bulk import of entries for the July to
December catch-up; pinning the Flutter version in the workflow and committing
`app/pubspec.lock`; removing `api/scripts/probe-deploy.js` and the `start`
script that points at it, once Ahmad has checked how hPanel starts the API.

---

## Open, not yet decided

| # | Question | Blocks |
| --- | --- | --- |
| A | Invoice numbering: continue 5026 or restart with a year prefix | Phase 3 |
| B | Email invoices from the system or download and send manually | Phase 3 |
| C | ~~Petty cash skipping approval~~ Decided: no, decision 070 | |
| D | ~~Staff seeing balances~~ Decided: a switch per person, decision 070. Built, decision 071 | |
| E | ~~Import timing~~ Answered by decision 037 | |
| F | ~~Two-factor login~~ Decided: password only for now, decision 070 | |
| G | ~~Auto-reject~~ Decided: never, decision 070 | |
| H | ~~Staff posting directly~~ Decided: per person, with a limit or none, decision 070. Built, decision 071 | |
| I | Table package: free grid or Syncfusion community licence. Needs a spike | Not blocking. Phase 1 shipped with Flutter's own widgets |
| J | Accountant review of TAXES.md and CHART-OF-ACCOUNTS.md. No accountant is formally engaged, decision 072 | Entering real tax rates, and relying on any figure for a return |
| K | ~~PRA registration~~ Answered: not registered. Whether it should be is for the accountant | Phase 1 |
| L | ~~argon2id or bcryptjs~~ Decided: bcryptjs stays, decision 054 | |
| M | Android emulator reaches the local API at 10.0.2.2, not localhost. Note for Phase 7 | Phase 7 |
| N | ~~Rejected entry's flags~~ Decided, decision 062 | |
| O | ~~Vendor on withheld tax~~ Decided, decision 062 | |
| P | ~~Tax management screen~~ Built, decision 067 | |

---

## Documentation rules

Added 2026-10-02 after step 1.1 found eight places where the documents
disagreed with each other or with the database. The cause was the same every
time: one fact written in several files, and only one copy corrected.

1. **One home per fact.** Database engine facts live in decision 041. Permission
   rules live in SCHEMA.md under Permissions. Migration numbers live in
   SCHEMA.md's migration table. Package versions live in `package.json` and
   `pubspec.yaml`, never retyped into prose. Other documents point at the home,
   they do not restate it.
2. **Never find-and-replace across files.** One file at a time, reading every
   hit. The sweep that caused this damage would have been harmless done that
   way.
3. **Anything in backticks is code, not prose.** `mysql2`,
   `utf8mb4_0900_ai_ci`, `coa_id`. A rename sweep never touches it.
4. **Decisions are appended, never rewritten.** Add a new entry that supersedes
   the old one and says so. Editing a decision in place is how a document ends
   up disagreeing with the code that was written from it.
5. **A document that describes a table is checked against the migration that
   built it,** not against an earlier draft of the document.
6. **Instructions given in chat are not a source of truth.** The files are. When
   the two disagree, say so and ask, rather than following either one silently.
   Two conflicts in step 1.1 came from chat instructions quoting superseded
   decisions.
7. ~~A guard script, `api/scripts/check-docs.js`~~ Dropped by decision 062.
   It was never written.
