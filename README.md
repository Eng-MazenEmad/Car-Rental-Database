# Car Rental System (Oracle SQL & PL/SQL)

A car rental database built in Oracle SQL and PL/SQL. It covers users and privileges, table design with constraints, stored functions, a booking procedure, reporting views, an audit trigger, and concurrency demonstrations (blocking and deadlock).

## Project Structure

```
Car_Rental_Project/
├── Member1_Database_Administration/
│   ├── 01_DBA_session.sql           # Roles, privileges, data dictionary checks
│   └── 02_MANAGER_USER_session.sql  # Creates USER1/USER2, ALTER USER, session info
├── Member2_Database_Design/
│   ├── 01_USER1_session.sql         # Sequences, tables, constraints, seed data
│   └── 02_USER2_session.sql         # Object grants, USER2 inserts rentals
├── Member3_Functions/
│   └── 01_USER1_functions.sql       # AVG_RENTAL_COST, CUSTOMER_TOTAL_COST, MOST_RENTED_CAR
├── Member4_Procedure/
│   └── 01_USER1_procedure.sql       # CREATE_RENTAL with validation and tests
├── Member5_Reporting_Views/
│   └── 01_USER1_reporting_views.sql # Cursor report, analytical query, views
├── Member6_Trigger_Logging/
│   └── 01_USER1_trigger.sql         # TRG_RENTALS_LOG trigger and tests
├── Member7_Concurrency/
│   ├── 01_blocking_demo.sql         # 3-session blocking demonstration
│   └── 02_deadlock_demo.sql         # 2-session deadlock demonstration (ORA-00060)
└── Viva_Cheat_Sheet.md              # Key questions and answers for oral discussion
```

## Database Schema

| Table        | Purpose                                              |
|--------------|------------------------------------------------------|
| `Cars`       | Vehicle catalogue: model, category, daily rate        |
| `Customers`  | Customer name and phone                               |
| `Rentals`    | Transactions: car, customer, dates, cost, status      |
| `Rentals_LOG`| Audit trail of INSERT and UPDATE actions on `Rentals` |

Sequences: `Cars_SEQ`, `Customers_SEQ`, `Rentals_SEQ`, `Rentals_LOG_SEQ`.

### Business Rules

- **Cost** = `CEIL(ReturnDate - RentalDate) * DailyRate`. Any partial day is billed as a full day.
- **Status** must be `'ACTIVE'`, `'RETURNED'`, or `'CANCELLED'`.
- **Cancelled rentals** never block a car and are ignored by all functions, views, and overlap checks.
- **Overlap**: two rentals conflict when `existing RentalDate < new ReturnDate AND existing ReturnDate > new RentalDate`.

## Database Objects

| Type      | Name                                                                 |
|-----------|----------------------------------------------------------------------|
| Functions | `AVG_RENTAL_COST(p_category)`, `CUSTOMER_TOTAL_COST(p_customer_id)`, `MOST_RENTED_CAR` |
| Procedure | `CREATE_RENTAL(p_car_id, p_customer_id, p_rental_date, p_return_date)` |
| Views     | `V_Rentals_DETAILS`, `V_Rentals_SUMMARY`                             |
| Trigger   | `TRG_RENTALS_LOG` (AFTER INSERT OR UPDATE ON `Rentals`)              |

### Error Codes (`CREATE_RENTAL`)

| Code     | Meaning                                                  |
|----------|----------------------------------------------------------|
| `-20003` | Return date is not after the rental date                 |
| `-20001` | The car is already booked for the requested dates        |

## Users and Roles

| Account        | Created by    | Purpose                                   |
|----------------|---------------|-------------------------------------------|
| `MANAGER_USER` | DBA           | Manager; holds `MANAGER_ROLE` with ADMIN OPTION |
| `USER1`        | MANAGER_USER  | Schema owner; creates all objects          |
| `USER2`        | MANAGER_USER  | Data entry; receives object privileges     |

## Setup and Execution

Run the files in this order. Each file names the session it should run in.

1. **Member 1:** `01_DBA_session.sql` as SYS/DBA, then `02_MANAGER_USER_session.sql` as `MANAGER_USER`.
2. **Member 2:** `01_USER1_session.sql` as `USER1`, then `02_USER2_session.sql` (grants as `USER1`, inserts as `USER2`).
3. **Members 3 to 6:** run each file as `USER1`.
4. **Member 7:** run the concurrency files across separate sessions, following the labelled steps.

### Requirements

- Oracle Database 12c or later.
- Oracle 12c+ outside a pluggable database requires the `C##` prefix for common users.
- Change the sample passwords in Member 1 before use.

### Notes

- Run `SET SERVEROUTPUT ON` in SQL*Plus or SQLcl to see `DBMS_OUTPUT` results.
- The blocking and deadlock demos must run in separate sessions. Running them in one session will not reproduce the wait.

## Testing

Each member's file includes its own tests:

- Functions are tested with `SELECT fn(...) FROM dual;`.
- `CREATE_RENTAL` has one successful call and failing calls for `-20003` and `-20001`.
- The trigger is tested with one INSERT and one UPDATE, followed by `SELECT * FROM Rentals_LOG;`.

## Team

| Member | Area                              |
|--------|-----------------------------------|
| 1      | Database administration           |
| 2      | Database design                   |
| 3      | Functions                         |
| 4      | Stored procedure                  |
| 5      | Reporting and views               |
| 6      | Trigger and logging               |
| 7      | Transactions and concurrency      |

## Viva Preparation

See [`Viva_Cheat_Sheet.md`](Viva_Cheat_Sheet.md) for crisp answers to the key technical questions in each area.
