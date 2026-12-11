// Batch H: what a staff member may see and do, and money checked again at
// approval. Decision 070.
//
//   - a staff member sees company balances only if the owner allows it; the
//     owner and admins always do. Entries stay visible either way
//   - the owner may let a staff member post their own entries, with a limit
//     or with none. Never anyone else's
//   - approving checks the money again: office cash and petty cash cannot go
//     below zero, a bank going below zero is a warning the approver confirms

import test, { before, after } from 'node:test';
import assert from 'node:assert/strict';

import {
  connect, dropAll, buildSchema, seedUsers, seedAccounts,
  startServer, signIn, accountId, userId, idempotencyKey,
} from './helpers/api.js';
import { businessToday } from '../core/dates.js';
import { WARNING_CODES } from '../modules/transactions/validation.js';

let connection;
let api;
const tokens = {};
let today;
let bankId;
let cashId;
let outCategory;
let inCategory;
let staffId;

const pkr = (minor) => ({ minor, currency: 'PKR' });

before(async () => {
  connection = await connect();
  await buildSchema(connection);
  await seedUsers(connection);
  await seedAccounts(connection);
  api = await startServer();
  for (const role of ['owner', 'admin', 'staff']) {
    tokens[role] = (await signIn(api, `${role}@test.local`)).body.accessToken;
  }
  today = businessToday();
  bankId = await accountId(connection, 'Winibex bank');
  cashId = await accountId(connection, 'Office cash');
  staffId = await userId(connection, 'staff@test.local');
  const [outs] = await connection.query(
    `SELECT c.id FROM categories c JOIN chart_of_accounts a ON a.id = c.coa_id
      WHERE c.direction = 'out' AND c.is_active = 1 AND a.type = 'expense' ORDER BY a.code LIMIT 1`,
  );
  outCategory = Number(outs[0].id);
  const [ins] = await connection.query(
    `SELECT c.id FROM categories c JOIN chart_of_accounts a ON a.id = c.coa_id
      WHERE c.direction = 'in' AND c.is_active = 1 AND a.type = 'income' ORDER BY a.code LIMIT 1`,
  );
  inCategory = Number(ins[0].id);
});

after(async () => {
  await api?.close();
  if (connection) {
    await dropAll(connection);
    await connection.end();
  }
});

async function setStaff(fields) {
  const response = await api.patch(`/people/${staffId}`, { token: tokens.owner, body: fields });
  assert.equal(response.status, 200, response.raw);
  return response.body.person;
}

function create(token, { accountId: account = bankId, direction = 'out', gross, description = 'Test entry', acknowledged = WARNING_CODES }) {
  return api.post('/transactions', {
    token, headers: idempotencyKey(),
    body: {
      date: today, direction, method: account === cashId ? 'cash' : 'online', description,
      categoryId: direction === 'out' ? outCategory : inCategory,
      accountId: account, gross: pkr(gross),
      acknowledged_warnings: acknowledged,
    },
  });
}

async function postByOwner(input) {
  const created = await create(tokens.owner, input);
  assert.equal(created.status, 201, created.raw);
  const id = created.body.transaction.id;
  const approved = await api.post(`/transactions/${id}/approve`, { token: tokens.owner, headers: idempotencyKey() });
  assert.equal(approved.status, 200, approved.raw);
  return id;
}

async function staffSubmits(input) {
  const created = await create(tokens.staff, input);
  assert.equal(created.status, 201, created.raw);
  const id = created.body.transaction.id;
  const submitted = await api.post(`/transactions/${id}/submit`, { token: tokens.staff });
  assert.equal(submitted.status, 200, submitted.raw);
  return id;
}

async function statusOf(id) {
  const [rows] = await connection.query('SELECT status, approval_method FROM transactions WHERE id = ?', [id]);
  return rows[0];
}

// --- migration 008 -----------------------------------------------------------------

test('070: migration 008 lets a staff limit exist only with own posting', async () => {
  await assert.rejects(
    connection.query(`UPDATE users SET approval_limit = 100000, auto_approve_own = 0 WHERE id = ?`, [staffId]),
    /chk_users_limit_meaningful/,
  );
  await connection.query(`UPDATE users SET approval_limit = 100000, auto_approve_own = 1 WHERE id = ?`, [staffId]);
  await connection.query(`UPDATE users SET approval_limit = NULL, auto_approve_own = 0 WHERE id = ?`, [staffId]);
});

test('070: migration 008 is recorded', async () => {
  const [rows] = await connection.query(
    `SELECT filename FROM schema_migrations WHERE filename = '008_staff_permissions.sql'`,
  );
  assert.equal(rows.length, 1);
});

// --- seeing balances ----------------------------------------------------------------

test('070: a staff member allowed to see balances sees them, and sign-in says so', async () => {
  await connection.query('UPDATE users SET can_see_balances = 1 WHERE id = ?', [staffId]);
  const login = await signIn(api, 'staff@test.local');
  assert.equal(login.body.user.canSeeBalances, true);

  const dashboard = await api.get('/dashboard', { token: tokens.staff });
  assert.equal(dashboard.status, 200, dashboard.raw);
  assert.notEqual(dashboard.body.cashHeld, null);
  assert.equal(dashboard.body.balancesHidden, false);
});

test('070: with the switch off, staff get the accounts but not the money in them', async () => {
  const person = await setStaff({ canSeeBalances: false });
  assert.equal(person.canSeeBalances, false);

  const login = await signIn(api, 'staff@test.local');
  assert.equal(login.body.user.canSeeBalances, false);

  const list = await api.get('/accounts', { token: tokens.staff });
  assert.equal(list.status, 200, list.raw);
  assert.ok(list.body.accounts.length >= 3, 'the entry form still needs the accounts');
  assert.ok(list.body.accounts.every((account) => account.balance === null));
  assert.equal(list.body.total, null);
  assert.equal(list.body.balancesHidden, true);

  const one = await api.get(`/accounts/${bankId}`, { token: tokens.staff });
  assert.equal(one.status, 200, one.raw);
  assert.equal(one.body.account.balance, null);

  const dashboard = await api.get('/dashboard', { token: tokens.staff });
  assert.equal(dashboard.status, 200, dashboard.raw);
  for (const field of ['cashHeld', 'monthIn', 'monthOut', 'monthNet']) {
    assert.equal(dashboard.body[field], null, `${field} is hidden`);
  }
  assert.equal(dashboard.body.balancesHidden, true);

  const petty = await api.get('/accounts/petty-cash', { token: tokens.staff });
  assert.equal(petty.status, 403, petty.raw);
  assert.match(petty.body.error.message, /Settings, People/);
});

test('070: hidden balances still leave the entries visible', async () => {
  const ledger = await api.get('/transactions', { token: tokens.staff });
  assert.equal(ledger.status, 200, ledger.raw);
});

test('070: the owner and admins always see balances, whatever the column says', async () => {
  for (const role of ['owner', 'admin']) {
    const dashboard = await api.get('/dashboard', { token: tokens[role] });
    assert.notEqual(dashboard.body.cashHeld, null, role);
    const list = await api.get('/accounts', { token: tokens[role] });
    assert.notEqual(list.body.total, null, role);
  }
  const people = await api.get('/people', { token: tokens.owner });
  const admin = people.body.people.find((p) => p.email === 'admin@test.local');
  assert.equal(admin.canSeeBalances, true);
});

test('070: a new staff member can be added with balances hidden or shown', async () => {
  const hidden = await api.post('/people', {
    token: tokens.owner,
    body: {
      name: 'Hidden', email: 'hidden@test.local', role: 'staff',
      temporaryPassword: 'Temporary-Pass-1', sharesOwnerLogin: false, canSeeBalances: false,
    },
  });
  assert.equal(hidden.status, 201, hidden.raw);
  assert.equal(hidden.body.person.canSeeBalances, false);

  const shown = await api.post('/people', {
    token: tokens.owner,
    body: {
      name: 'Shown', email: 'shown@test.local', role: 'staff',
      temporaryPassword: 'Temporary-Pass-1', sharesOwnerLogin: false, canSeeBalances: true,
    },
  });
  assert.equal(shown.status, 201, shown.raw);
  assert.equal(shown.body.person.canSeeBalances, true);
});

// --- staff posting their own entries --------------------------------------------------

test('070: by default a staff member cannot post their own entry', async () => {
  await setStaff({ canSeeBalances: true, autoApproveOwn: false });
  const created = await create(tokens.staff, { gross: 50000 });
  const id = created.body.transaction.id;
  const posted = await api.post(`/transactions/${id}/approve`, { token: tokens.staff, headers: idempotencyKey() });
  assert.equal(posted.status, 403, posted.raw);
});

test('070: a staff member allowed to post does so within the limit, recorded as auto', async () => {
  const person = await setStaff({ autoApproveOwn: true, approvalLimit: pkr(1000000) });
  assert.equal(person.autoApproveOwn, true);
  assert.equal(person.approvalLimit.minor, 1000000);

  const created = await create(tokens.staff, { gross: 1000000, description: 'Within the limit' });
  const id = created.body.transaction.id;
  const posted = await api.post(`/transactions/${id}/approve`, { token: tokens.staff, headers: idempotencyKey() });
  assert.equal(posted.status, 200, posted.raw);
  const row = await statusOf(id);
  assert.equal(row.status, 'posted');
  assert.equal(row.approval_method, 'auto');
});

test('070: over the limit, the staff member is told to send it for approval', async () => {
  const created = await create(tokens.staff, { gross: 1000001, description: 'Over the limit' });
  const id = created.body.transaction.id;
  const posted = await api.post(`/transactions/${id}/approve`, { token: tokens.staff, headers: idempotencyKey() });
  assert.equal(posted.status, 403, posted.raw);
  assert.equal(posted.body.error.code, 'APPROVAL_LIMIT_EXCEEDED');
  assert.match(posted.body.error.message, /Send this one for approval/);

  const submitted = await api.post(`/transactions/${id}/submit`, { token: tokens.staff });
  assert.equal(submitted.status, 200, submitted.raw);
  const approved = await api.post(`/transactions/${id}/approve`, { token: tokens.owner, headers: idempotencyKey() });
  assert.equal(approved.status, 200, approved.raw);
});

test('070: with no limit, the staff member posts any size', async () => {
  const person = await setStaff({ autoApproveOwn: true, approvalLimit: null });
  assert.equal(person.approvalLimit, null);
  const created = await create(tokens.staff, { gross: 90000000, description: 'Large, no limit' });
  const posted = await api.post(`/transactions/${created.body.transaction.id}/approve`, {
    token: tokens.staff, headers: idempotencyKey(),
  });
  assert.equal(posted.status, 200, posted.raw);
});

test('070: a staff member allowed to post never approves anyone else', async () => {
  const created = await create(tokens.admin, { gross: 50000, description: 'Admin entry' });
  const id = created.body.transaction.id;
  await api.post(`/transactions/${id}/submit`, { token: tokens.admin });
  const response = await api.post(`/transactions/${id}/approve`, { token: tokens.staff, headers: idempotencyKey() });
  assert.equal(response.status, 403, response.raw);
});

test('070: switching own posting off clears the limit', async () => {
  await setStaff({ autoApproveOwn: true, approvalLimit: pkr(500000) });
  const person = await setStaff({ autoApproveOwn: false });
  assert.equal(person.autoApproveOwn, false);
  assert.equal(person.approvalLimit, null);
  const login = await signIn(api, 'staff@test.local');
  assert.equal(login.body.user.autoApproveOwn, false);
});

// --- money checked again at approval ----------------------------------------------------

test('070: approval is refused when office cash was spent since the entry was made', async () => {
  await postByOwner({ accountId: cashId, direction: 'in', gross: 1000000, description: 'Cash in' });

  const first = await staffSubmits({ accountId: cashId, gross: 800000, description: 'First cash spend' });
  const second = await staffSubmits({ accountId: cashId, gross: 800000, description: 'Second cash spend' });

  const ok = await api.post(`/transactions/${first}/approve`, { token: tokens.owner, headers: idempotencyKey() });
  assert.equal(ok.status, 200, ok.raw);

  const refused = await api.post(`/transactions/${second}/approve`, { token: tokens.owner, headers: idempotencyKey() });
  assert.equal(refused.status, 400, refused.raw);
  assert.equal(refused.body.error.code, 'CASH_BELOW_ZERO');
  assert.match(refused.body.error.message, /holds PKR 2,000/);
  assert.equal((await statusOf(second)).status, 'pending', 'it waits, it is not rejected');

  const stillRefused = await api.post(`/transactions/${second}/approve`, {
    token: tokens.owner, headers: idempotencyKey(), body: { acknowledged_warnings: WARNING_CODES },
  });
  assert.equal(stillRefused.status, 400, 'confirming does not get past a block');

  await postByOwner({ accountId: cashId, direction: 'in', gross: 1000000, description: 'Cash top up' });
  const after = await api.post(`/transactions/${second}/approve`, { token: tokens.owner, headers: idempotencyKey() });
  assert.equal(after.status, 200, after.raw);
});

test('070: a bank going below zero at approval is a warning the approver confirms', async () => {
  const [rows] = await connection.query(
    `SELECT COALESCE(SUM(j.debit - j.credit), 0) AS balance FROM journal_lines j
       JOIN transactions t ON t.id = j.transaction_id
       JOIN accounts a ON a.coa_id = j.coa_id
      WHERE a.id = ? AND t.status IN ('posted', 'reversed')`,
    [bankId],
  );
  // Bring the bank to exactly PKR 10,000, so the rest of the test knows it.
  const balance = Number(rows[0].balance);
  const topUp = 1000000 - balance;
  assert.ok(topUp > 0);
  await postByOwner({ direction: 'in', gross: topUp, description: 'Bank to 10,000' });

  // Every warning but the bank one is confirmed, so neither entry carries a
  // bank flag from the day it was made.
  const others = WARNING_CODES.filter((code) => code !== 'BANK_BELOW_ZERO');
  const first = await staffSubmits({ gross: 800000, description: 'First bank spend', acknowledged: others });
  const second = await staffSubmits({ gross: 800000, description: 'Second bank spend', acknowledged: others });

  const ok = await api.post(`/transactions/${first}/approve`, { token: tokens.owner, headers: idempotencyKey() });
  assert.equal(ok.status, 200, ok.raw);

  const asked = await api.post(`/transactions/${second}/approve`, { token: tokens.owner, headers: idempotencyKey() });
  assert.equal(asked.status, 409, asked.raw);
  assert.equal(asked.body.error.code, 'VALIDATION_WARNINGS');
  const warning = asked.body.error.details.warnings[0];
  assert.equal(warning.code, 'BANK_BELOW_ZERO');
  assert.match(warning.message, /Winibex bank/);
  assert.match(warning.message, /PKR 2,000/);

  const confirmed = await api.post(`/transactions/${second}/approve`, {
    token: tokens.owner, headers: idempotencyKey(), body: { acknowledged_warnings: ['BANK_BELOW_ZERO'] },
  });
  assert.equal(confirmed.status, 200, confirmed.raw);

  const [flags] = await connection.query(
    `SELECT code, acknowledged_by FROM entry_flags WHERE transaction_id = ? AND code = 'BANK_BELOW_ZERO'`,
    [second],
  );
  assert.equal(flags.length, 1, 'the confirmation is kept on the entry');
  assert.notEqual(flags[0].acknowledged_by, null);
});

test('070: a bank warning confirmed when the entry was made is not asked again', async () => {
  const id = await staffSubmits({ gross: 50000000, description: 'Known overdraft' });
  const [flags] = await connection.query(
    `SELECT id FROM entry_flags WHERE transaction_id = ? AND code = 'BANK_BELOW_ZERO'`, [id],
  );
  assert.equal(flags.length, 1, 'confirmed at entry');

  const approved = await api.post(`/transactions/${id}/approve`, { token: tokens.owner, headers: idempotencyKey() });
  assert.equal(approved.status, 200, approved.raw);
});

test('070: money in is never stopped at approval', async () => {
  const id = await staffSubmits({ direction: 'in', gross: 50000, description: 'Client paid' });
  const approved = await api.post(`/transactions/${id}/approve`, { token: tokens.owner, headers: idempotencyKey() });
  assert.equal(approved.status, 200, approved.raw);
});
