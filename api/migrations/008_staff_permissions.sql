-- 008_staff_permissions
--
-- Two switches per person, decided by Ahmad in decision 070.
--
-- 1. can_see_balances: whether a staff member sees the company's money on
--    the dashboard and the Accounts screen. The owner and admins always do,
--    whatever this says. Everyone who exists when this runs is set to 1, so
--    nobody loses what they see today until the owner switches it off.
--
-- 2. Staff may post their own entries without approval when the owner allows
--    it for that person. auto_approve_own was admin and owner only; staff may
--    now carry it too. For staff, approval_limit is the largest of their own
--    entries they may post that way, and only means something with
--    auto_approve_own on. For an admin it stays the largest entry they may
--    approve. Null still means no limit.
--
-- A new file, decision 052.

ALTER TABLE users
  ADD COLUMN can_see_balances TINYINT(1) NOT NULL DEFAULT 0
    COMMENT 'Staff only. The owner and admins always see balances'
    AFTER shares_owner_login;

UPDATE users SET can_see_balances = 1;

ALTER TABLE users
  DROP CONSTRAINT chk_users_limit_is_admin_only,
  DROP CONSTRAINT chk_users_auto_approve_not_staff;

ALTER TABLE users
  ADD CONSTRAINT chk_users_limit_meaningful
    CHECK (approval_limit IS NULL OR role = 'admin' OR (role = 'staff' AND auto_approve_own = 1));

INSERT INTO schema_migrations (filename)
VALUES ('008_staff_permissions.sql')
ON DUPLICATE KEY UPDATE filename = filename;
