-- =====================================================
-- Member 2 | Session: USER1 (schema owner)
-- Part (b): tables, constraints, sequences, reference data
-- =====================================================

CREATE SEQUENCE Cars_SEQ       START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE Customers_SEQ  START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE Rentals_SEQ    START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE Rentals_LOG_SEQ START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE TABLE Cars (
    CarID      NUMBER        CONSTRAINT pk_cars PRIMARY KEY,
    Model      VARCHAR2(60)  CONSTRAINT nn_cars_model NOT NULL,
    Category   VARCHAR2(30)  CONSTRAINT nn_cars_category NOT NULL,
    DailyRate  NUMBER        CONSTRAINT nn_cars_rate NOT NULL
                             CONSTRAINT chk_cars_rate CHECK (DailyRate > 0)
);

CREATE TABLE Customers (
    CustomerID  NUMBER        CONSTRAINT pk_customers PRIMARY KEY,
    Name        VARCHAR2(80)  CONSTRAINT nn_customers_name NOT NULL,
    Phone       VARCHAR2(20)  CONSTRAINT nn_customers_phone NOT NULL
);

CREATE TABLE Rentals (
    RentalID    NUMBER    CONSTRAINT pk_rentals PRIMARY KEY,
    CarID       NUMBER    CONSTRAINT nn_rentals_car NOT NULL
                          CONSTRAINT fk_rentals_car REFERENCES Cars (CarID),
    CustomerID  NUMBER    CONSTRAINT nn_rentals_customer NOT NULL
                          CONSTRAINT fk_rentals_customer REFERENCES Customers (CustomerID),
    RentalDate  DATE      CONSTRAINT nn_rentals_start NOT NULL,
    ReturnDate  DATE      CONSTRAINT nn_rentals_end NOT NULL
                          CONSTRAINT chk_rentals_dates CHECK (ReturnDate > RentalDate),
    Cost        NUMBER,
    Status      VARCHAR2(10)
                CONSTRAINT chk_rentals_status
                CHECK (Status IN ('ACTIVE', 'RETURNED', 'CANCELLED'))
);

CREATE TABLE Rentals_LOG (
    LogID       NUMBER     CONSTRAINT pk_rentals_log PRIMARY KEY,
    RentalID    NUMBER,
    ActionType  VARCHAR2(10),
    ActionTime  TIMESTAMP
);

-- Reference data: 6 cars across 5 categories
INSERT INTO Cars VALUES (Cars_SEQ.NEXTVAL, 'Toyota Yaris',    'Economy', 25);
INSERT INTO Cars VALUES (Cars_SEQ.NEXTVAL, 'Hyundai Elantra', 'Compact', 35);
INSERT INTO Cars VALUES (Cars_SEQ.NEXTVAL, 'Kia Sportage',    'SUV',     60);
INSERT INTO Cars VALUES (Cars_SEQ.NEXTVAL, 'BMW 5 Series',    'Luxury',  120);
INSERT INTO Cars VALUES (Cars_SEQ.NEXTVAL, 'Toyota Hiace',    'Van',     90);
INSERT INTO Cars VALUES (Cars_SEQ.NEXTVAL, 'Nissan Sentra',   'Compact', 38);

-- Reference data: 5 customers
INSERT INTO Customers VALUES (Customers_SEQ.NEXTVAL, 'Ahmed Hassan',  '01012345678');
INSERT INTO Customers VALUES (Customers_SEQ.NEXTVAL, 'Sara Mostafa',  '01098765432');
INSERT INTO Customers VALUES (Customers_SEQ.NEXTVAL, 'John Miller',   '0155512345');
INSERT INTO Customers VALUES (Customers_SEQ.NEXTVAL, 'Layla Ibrahim', '0114455667');
INSERT INTO Customers VALUES (Customers_SEQ.NEXTVAL, 'Omar Khaled',   '01222333444');

-- Seed rentals with all three statuses
INSERT INTO Rentals VALUES (Rentals_SEQ.NEXTVAL, 1, 1, DATE '2026-01-05', DATE '2026-01-08',  75,  'RETURNED');
INSERT INTO Rentals VALUES (Rentals_SEQ.NEXTVAL, 4, 2, DATE '2026-01-10', DATE '2026-01-12', 240,  'RETURNED');
INSERT INTO Rentals VALUES (Rentals_SEQ.NEXTVAL, 3, 3, DATE '2026-02-01', DATE '2026-02-05', 240,  'RETURNED');
INSERT INTO Rentals VALUES (Rentals_SEQ.NEXTVAL, 5, 5, DATE '2026-12-05', DATE '2026-12-12', 630,  'ACTIVE');
INSERT INTO Rentals VALUES (Rentals_SEQ.NEXTVAL, 2, 1, DATE '2026-12-01', DATE '2026-12-04', 105,  'CANCELLED');

COMMIT;
