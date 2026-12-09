-- =====================================================
-- Member 7 | Part (i): Blocking demonstration (3 sessions)
-- Run each block in the session named above it.
-- =====================================================

-- ---------- Session 1: USER1 (holds the lock) ----------
UPDATE Rentals
   SET Status = 'RETURNED'
 WHERE RentalID = 4;
-- Do NOT commit. The row stays locked.

-- ---------- Session 2: USER2 (waits on the lock) ----------
UPDATE USER1.Rentals
   SET Status = 'RETURNED'
 WHERE RentalID = 4;
-- This statement hangs until Session 1 ends its transaction.

-- ---------- Session 3: MANAGER_USER (identify blocker and waiter) ----------
SELECT s.SID,
       s.SERIAL#,
       s.USERNAME,
       s.STATUS,
       s.EVENT,
       s.BLOCKING_SESSION
  FROM V$SESSION s
 WHERE s.USERNAME IN ('USER1', 'USER2')
    OR s.BLOCKING_SESSION IS NOT NULL;

-- ---------- Cleanup ----------
-- Session 1 (USER1):
ROLLBACK;
-- Session 2 (USER2) finishes after the rollback:
ROLLBACK;
