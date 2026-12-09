-- =====================================================
-- Member 5 | Session: USER1
-- Parts (f), (g), (h): reporting block, analytical query, views
-- =====================================================

SET SERVEROUTPUT ON

-- ---------- Part (f): reporting block ----------
DECLARE
    CURSOR c_rentals IS
        SELECT cu.Name,
               c.Model,
               c.Category,
               r.RentalDate,
               r.ReturnDate,
               r.Cost,
               r.Status
          FROM Rentals r
          JOIN Customers cu ON cu.CustomerID = r.CustomerID
          JOIN Cars c       ON c.CarID = r.CarID
         ORDER BY r.RentalDate;

    v_state VARCHAR2(20);
BEGIN
    DBMS_OUTPUT.PUT_LINE('Rental report');
    DBMS_OUTPUT.PUT_LINE(RPAD('-', 90, '-'));

    FOR rec IN c_rentals LOOP
        IF rec.Status = 'ACTIVE' THEN
            v_state := 'On rent';
        ELSIF rec.Status = 'RETURNED' THEN
            v_state := 'Returned';
        ELSE
            v_state := 'Cancelled';
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            RPAD(rec.Name, 16)                     || ' | ' ||
            RPAD(rec.Model, 18)                    || ' | ' ||
            RPAD(rec.Category, 9)                  || ' | ' ||
            TO_CHAR(rec.RentalDate, 'DD-Mon-YYYY') || ' | ' ||
            TO_CHAR(rec.ReturnDate, 'DD-Mon-YYYY') || ' | ' ||
            LPAD(TO_CHAR(rec.Cost), 6)             || ' | ' ||
            v_state
        );
    END LOOP;
END;
/

-- ---------- Part (g): analytical query ----------
SELECT c.Category,
       COUNT(r.RentalID)                      AS total_rentals,
       SUM(CEIL(r.ReturnDate - r.RentalDate)) AS total_days_rented,
       SUM(r.Cost)                            AS total_revenue
  FROM Cars c
  JOIN Rentals r ON r.CarID = c.CarID
 WHERE r.Status <> 'CANCELLED'
 GROUP BY c.Category
 ORDER BY total_revenue DESC;

-- ---------- Part (h): views ----------
CREATE OR REPLACE VIEW V_Rentals_DETAILS AS
SELECT r.RentalID,
       cu.Name                           AS Customer_Name,
       c.Model                           AS Car_Model,
       c.Category,
       r.RentalDate,
       r.ReturnDate,
       CEIL(r.ReturnDate - r.RentalDate) AS Number_Of_Days,
       r.Cost,
       r.Status
  FROM Rentals r
  JOIN Customers cu ON cu.CustomerID = r.CustomerID
  JOIN Cars c       ON c.CarID = r.CarID;

CREATE OR REPLACE VIEW V_Rentals_SUMMARY AS
SELECT c.Category,
       COUNT(*)    AS Number_Of_Rentals,
       SUM(r.Cost) AS Total_Cost
  FROM Rentals r
  JOIN Cars c ON c.CarID = r.CarID
 WHERE r.Status <> 'CANCELLED'
 GROUP BY c.Category;

-- Verification
SELECT * FROM V_Rentals_DETAILS ORDER BY RentalID;
SELECT * FROM V_Rentals_SUMMARY ORDER BY Category;
