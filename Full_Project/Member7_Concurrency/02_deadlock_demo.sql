-- =====================================================
-- Member 7 | Part (j): Deadlock demonstration (2 sessions)
-- Run the steps in the order given, switching sessions.
-- =====================================================

-- ---------- Session 1: USER1 ----------
-- Step 1: lock Rentals row X
UPDATE Rentals SET Status = 'RETURNED' WHERE RentalID = 1;

-- ---------- Session 2: USER2 ----------
-- Step 2: lock Cars row Y
UPDATE USER1.Cars SET DailyRate = DailyRate + 1 WHERE CarID = 3;

-- ---------- Session 1: USER1 ----------
-- Step 3: wait for Cars row Y, which Session 2 holds
UPDATE Cars SET DailyRate = DailyRate + 1 WHERE CarID = 3;

-- ---------- Session 2: USER2 ----------
-- Step 4: request Rentals row X, which Session 1 holds. This closes the cycle.
UPDATE USER1.Rentals SET Status = 'RETURNED' WHERE RentalID = 1;
-- Expected: ORA-00060: deadlock detected while waiting for resource

-- ---------- Cleanup ----------
-- Session 2 (USER2): releases the Cars row it still holds
ROLLBACK;
-- Session 1 (USER1):
ROLLBACK;
