-- =====================================================
-- Member 3 | Session: USER1
-- Part (d): 3 stored functions and their tests
-- =====================================================

SET SERVEROUTPUT ON

CREATE OR REPLACE FUNCTION AVG_RENTAL_COST (p_category IN VARCHAR2)
RETURN NUMBER
IS
    v_avg NUMBER;
BEGIN
    SELECT ROUND(NVL(AVG(r.Cost), 0), 2)
      INTO v_avg
      FROM Rentals r
      JOIN Cars c ON c.CarID = r.CarID
     WHERE c.Category = p_category
       AND r.Status <> 'CANCELLED';

    RETURN v_avg;
END AVG_RENTAL_COST;
/

CREATE OR REPLACE FUNCTION CUSTOMER_TOTAL_COST (p_customer_id IN NUMBER)
RETURN NUMBER
IS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(Cost), 0)
      INTO v_total
      FROM Rentals
     WHERE CustomerID = p_customer_id
       AND Status <> 'CANCELLED';

    RETURN v_total;
END CUSTOMER_TOTAL_COST;
/

CREATE OR REPLACE FUNCTION MOST_RENTED_CAR
RETURN VARCHAR2
IS
    v_model Cars.Model%TYPE;
BEGIN
    SELECT c.Model
      INTO v_model
      FROM Rentals r
      JOIN Cars c ON c.CarID = r.CarID
     WHERE r.Status <> 'CANCELLED'
     GROUP BY c.CarID, c.Model
     ORDER BY COUNT(*) DESC, c.CarID ASC
     FETCH FIRST 1 ROWS ONLY;

    RETURN v_model;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
END MOST_RENTED_CAR;
/

-- ---------- Mandatory tests ----------
SELECT AVG_RENTAL_COST('SUV')     AS avg_suv_cost FROM dual;
SELECT AVG_RENTAL_COST('Economy') AS avg_economy  FROM dual;
SELECT CUSTOMER_TOTAL_COST(1)     AS ahmed_total  FROM dual;
SELECT CUSTOMER_TOTAL_COST(2)     AS sara_total   FROM dual;
SELECT MOST_RENTED_CAR()          AS most_rented  FROM dual;
