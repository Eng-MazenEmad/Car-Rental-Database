-- =====================================================
-- Member 6 | Session: USER1
-- Part (k): TRG_RENTALS_LOG trigger and tests
-- =====================================================

SET SERVEROUTPUT ON

CREATE OR REPLACE TRIGGER TRG_RENTALS_LOG
AFTER INSERT OR UPDATE ON Rentals
FOR EACH ROW
BEGIN
    INSERT INTO Rentals_LOG (LogID, RentalID, ActionType, ActionTime)
    VALUES (
        Rentals_LOG_SEQ.NEXTVAL,
        CASE WHEN INSERTING THEN :NEW.RentalID ELSE :OLD.RentalID END,
        CASE WHEN INSERTING THEN 'INSERT' ELSE 'UPDATE' END,
        SYSTIMESTAMP
    );
END TRG_RENTALS_LOG;
/

-- Test 1: one new INSERT
INSERT INTO Rentals (RentalID, CarID, CustomerID, RentalDate, ReturnDate, Cost, Status)
VALUES (Rentals_SEQ.NEXTVAL, 6, 5, DATE '2026-12-22', DATE '2026-12-24', 76, 'ACTIVE');

-- Test 2: one UPDATE
UPDATE Rentals
   SET Status = 'RETURNED'
 WHERE RentalID = 4;

COMMIT;

-- Show the log
SELECT * FROM Rentals_LOG ORDER BY LogID;
