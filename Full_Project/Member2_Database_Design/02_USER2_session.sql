-- =====================================================
-- Member 2 | Session: USER1 grants, then USER2 inserts
-- Part (a): object privileges, plus 5 valid Rentals rows
-- =====================================================

-- ---------- Session: USER1 ----------
GRANT INSERT, UPDATE ON Rentals TO USER2 WITH GRANT OPTION;
GRANT SELECT ON Cars      TO USER2 WITH GRANT OPTION;
GRANT SELECT ON Customers TO USER2 WITH GRANT OPTION;
GRANT UPDATE ON Cars      TO USER2;

-- ---------- Session: USER2 ----------
INSERT INTO USER1.Rentals (RentalID, CarID, CustomerID, RentalDate, ReturnDate, Cost, Status)
VALUES (USER1.Rentals_SEQ.NEXTVAL, 1, 2, DATE '2026-03-01', DATE '2026-03-03', 50, 'RETURNED');

INSERT INTO USER1.Rentals (RentalID, CarID, CustomerID, RentalDate, ReturnDate, Cost, Status)
VALUES (USER1.Rentals_SEQ.NEXTVAL, 2, 3, DATE '2026-03-05', DATE '2026-03-08', 105, 'RETURNED');

INSERT INTO USER1.Rentals (RentalID, CarID, CustomerID, RentalDate, ReturnDate, Cost, Status)
VALUES (USER1.Rentals_SEQ.NEXTVAL, 3, 4, DATE '2026-03-10', DATE '2026-03-12', 120, 'RETURNED');

INSERT INTO USER1.Rentals (RentalID, CarID, CustomerID, RentalDate, ReturnDate, Cost, Status)
VALUES (USER1.Rentals_SEQ.NEXTVAL, 6, 5, DATE '2026-03-15', DATE '2026-03-18', 114, 'RETURNED');

INSERT INTO USER1.Rentals (RentalID, CarID, CustomerID, RentalDate, ReturnDate, Cost, Status)
VALUES (USER1.Rentals_SEQ.NEXTVAL, 4, 1, DATE '2026-03-20', DATE '2026-03-21', 120, 'ACTIVE');

COMMIT;

-- ---------- Session: USER1 (verification) ----------
SELECT * FROM USER1.Rentals ORDER BY RentalID;

-- Data dictionary checks: object privileges and GRANT OPTION
SELECT GRANTEE, TABLE_NAME, PRIVILEGE, GRANTABLE
  FROM USER_TAB_PRIVS_MADE
 WHERE GRANTEE = 'USER2';
