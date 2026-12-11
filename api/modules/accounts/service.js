// Accounts and their balances.
//
// The app never adds these up itself. It shows what this returns. Anything
// computed on a client can be tampered with, and two places that both know how
// to calculate a balance will eventually disagree.

import { getPool } from '../../core/db.js';
import { forbidden, notFound } from '../../core/errors.js';
import { money } from '../../core/money.js';
import { businessToday, monthStart as firstOfMonth, nextMonthStart } from '../../core/dates.js';
import * as repo from './repository.js';

const BASE_CURRENCY = 'PKR';

export async function isHistoryMerged(runner = getPool()) {
  const setting = await repo.readSetting(runner, 'history_merged');
  if (!setting) return false;
  return setting.value === 'true' || setting.value === '1';
}

// A ledger code has a normal side. For a bank account, an asset, debits
// increase it. For a liability or income account, credits do. Reporting a raw
// debit total would show a credit-normal account with the sign flipped.
function balanceOf(row) {
  const netDebit = Number(row.net_debit);
  return row.normal_balance === 'debit' ? netDebit : -netDebit;
}

function present(row, { hideBalances = false } = {}) {
  return {
    id: Number(row.id),
    name: row.name,
    type: row.type,
    isActive: Boolean(row.is_active),
    openingDate: row.opening_date,
    ownerUserId: row.owner_user_id === null ? null : Number(row.owner_user_id),
    ledger: {
      id: Number(row.coa_id),
      code: row.coa_code,
      name: row.coa_name,
      normalBalance: row.normal_balance,
    },
    balance: hideBalances ? null : money(balanceOf(row), BASE_CURRENCY),
  };
}

// Staff without the right to see balances get the accounts, so the entry form
// can offer them, but not the money in them. Decision 070.
const HIDDEN = 'Balances are hidden for your login. The owner can change this under Settings, People.';

export async function listAccounts({ includeInactive = false, hideBalances = false } = {}) {
  const pool = getPool();
  const historyMerged = await isHistoryMerged(pool);
  const rows = await repo.listWithBalances(pool, { historyMerged });

  const shown = rows.filter((row) => includeInactive || row.is_active);

  // Cash the company actually holds. Pass-through accounts are included
  // because the money in them is the company's, sitting in someone's personal
  // account in transit.
  const total = shown.reduce((sum, row) => sum + balanceOf(row), 0);

  return {
    accounts: shown.map((row) => present(row, { hideBalances })),
    total: hideBalances ? null : money(total, BASE_CURRENCY),
    historyMerged,
    balancesHidden: hideBalances,
  };
}

// --- petty cash -------------------------------------------------------------

// An imprest float is a fixed amount of cash the office is meant to hold. When
// it drops below that, the difference is what should be drawn to restore it.
// The float is a setting, not a constant, so it can change without a release.
export async function pettyCashStatus({ hideBalances = false } = {}) {
  if (hideBalances) throw forbidden(HIDDEN);
  const pool = getPool();

  const [rows] = await pool.query(
    `SELECT value FROM settings WHERE setting_key = 'petty_cash_imprest'`,
  );
  const imprest = rows[0]?.value === undefined || rows[0]?.value === null || rows[0].value === ''
    ? null
    : Number(rows[0].value);

  const historyMerged = await isHistoryMerged(pool);
  const all = await repo.listWithBalances(pool, { historyMerged });
  const petty = all.filter((row) => row.type === 'petty_cash').map((row) => present(row));

  return {
    imprest: imprest === null ? null : money(imprest, BASE_CURRENCY),
    accounts: petty.map((account) => {
      const shortfall = imprest === null ? 0 : Math.max(imprest - account.balance.minor, 0);
      return {
        ...account,
        belowFloat: imprest !== null && account.balance.minor < imprest,
        suggestedTopUp: money(shortfall, BASE_CURRENCY),
      };
    }),
  };
}

export async function getAccount(id, { hideBalances = false } = {}) {
  const pool = getPool();
  const historyMerged = await isHistoryMerged(pool);
  const row = await repo.findWithBalance(pool, id, { historyMerged });
  if (!row) throw notFound('That account does not exist.');
  return present(row, { hideBalances });
}

export async function dashboard({ hideBalances = false } = {}) {
  const pool = getPool();
  const historyMerged = await isHistoryMerged(pool);

  // This month in Pakistan, not in UTC. For the first five hours of every
  // month the UTC month is still the previous one. D9.
  const today = businessToday();
  const monthStart = firstOfMonth(today);
  const monthEnd = nextMonthStart(today);

  const totals = await repo.dashboardTotals(pool, { historyMerged, monthStart, monthEnd });

  const figure = (minor) => (hideBalances ? null : money(minor, BASE_CURRENCY));
  return {
    cashHeld: figure(totals.cashNet),
    monthIn: figure(totals.moneyIn),
    monthOut: figure(totals.moneyOut),
    monthNet: figure(totals.moneyIn - totals.moneyOut),
    pendingCount: totals.pendingCount,
    openFlagCount: totals.openFlagCount,
    historyMerged,
    balancesHidden: hideBalances,
  };
}

// Exposed for the invariant test: the balance from journal lines and the
// balance from transactions must be the same number.
export async function balanceFromTransactions(accountId) {
  const pool = getPool();
  const historyMerged = await isHistoryMerged(pool);
  return repo.balanceFromTransactions(pool, accountId, { historyMerged });
}
