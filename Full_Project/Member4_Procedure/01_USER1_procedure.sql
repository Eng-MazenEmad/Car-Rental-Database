-- =====================================================
-- Member 4 | Session: USER1
-- Part (e): CREATE_RENTAL procedure and its tests
-- =====================================================

SET SERVEROUTPUT ON

CREATE OR REPLACE PROCEDURE CREATE_RENTAL (
    p_car_id       IN NUMBER,
    p_customer_id  IN NUMBER,
    p_rental_date  IN DATE,
    p_return_date  IN DATE
)
IS
    v_conflicts   NUMBER;
    v_daily_rate  Cars.DailyRate%TYPE;
    v_cost        NUMBER;
BEGIN
    -- Rule 1: return date must come after rental date (-20003)
    IF p_return_date <= p_rental_date THEN
        RAISE_APPLICATION_ERROR(-20003, 'Return date must be after the rental date.');
    END IF;

    -- Rule 2: no overlap with non-cancelled rentals (-20001)
    SELECT COUNT(*)
      INTO v_conflicts
      FROM Rentals
     WHERE CarID = p_car_id
       AND Status <> 'CANCELLED'
       AND RentalDate < p_return_date
       AND ReturnDate > p_rental_date;

    IF v_conflicts > 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'This car is already booked for the requested dates.');
    END IF;

    -- Fetch the daily rate (car must exist)
    SELECT DailyRate
      INTO v_daily_rate
      FROM Cars
     WHERE CarID = p_car_id;

    -- Cost = CEIL(days) * DailyRate
    v_cost := CEIL(p_return_date - p_rental_date) * v_daily_rate;

    INSERT INTO Rentals (RentalID, CarID, CustomerID, RentalDate, ReturnDate, Cost, Status)
    VALUES (Rentals_SEQ.NEXTVAL, p_car_id, p_customer_id, p_rental_date, p_return_date, v_cost, 'ACTIVE');
END CREATE_RENTAL;
/

-- Successful call
BEGIN
    CREATE_RENTAL(1, 4, DATE '2026-12-15', DATE '2026-12-18');
    DBMS_OUTPUT.PUT_LINE('Success: rental created.');
END;
/

-- Failing call for -20003 (return date equals rental date)
BEGIN
    CREATE_RENTAL(2, 3, DATE '2026-12-20', DATE '2026-12-20');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Expected failure: ' || SQLERRM);
END;
/

-- Failing call for -20001 (car 5 is booked Dec 5 to 12)
BEGIN
    CREATE_RENTAL(5, 2, DATE '2026-12-10', DATE '2026-12-14');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Expected failure: ' || SQLERRM);
END;
/

COMMIT;
