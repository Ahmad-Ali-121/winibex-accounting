import { Router } from 'express';
import { z } from 'zod';

import { parseOrThrow } from '../../core/errors.js';
import { requireAuth, seesBalances } from '../../core/auth.js';
import * as service from './service.js';

export const accountRoutes = Router();

const listQuery = z.object({
  includeInactive: z.enum(['true', 'false']).optional(),
});

const idParam = z.object({
  id: z.coerce.number().int().positive(),
});

// Everyone signed in sees the accounts, because the entry form needs them.
// Whether they see the money in them is decided per person: the owner and
// admins always, staff when the owner has switched it on. Without it the
// figures come back as null and balancesHidden is true. Decision 070, open
// item D.
accountRoutes.get('/accounts', requireAuth, async (req, res) => {
  const query = parseOrThrow(listQuery, req.query ?? {});
  res.json(await service.listAccounts({
    includeInactive: query.includeInactive === 'true',
    hideBalances: !seesBalances(req.user),
  }));
});

accountRoutes.get('/dashboard', requireAuth, async (req, res) => {
  res.json(await service.dashboard({ hideBalances: !seesBalances(req.user) }));
});

// Declared before /accounts/:id, or Express matches "petty-cash" as an id.
accountRoutes.get('/accounts/petty-cash', requireAuth, async (req, res) => {
  res.json(await service.pettyCashStatus({ hideBalances: !seesBalances(req.user) }));
});

accountRoutes.get('/accounts/:id', requireAuth, async (req, res) => {
  const { id } = parseOrThrow(idParam, req.params);
  res.json({ account: await service.getAccount(id, { hideBalances: !seesBalances(req.user) }) });
});
