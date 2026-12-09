-- =====================================================
-- Member 1 | Session: MANAGER_USER
-- Parts (a) and (c)
-- =====================================================

-- Create the schema owner and the data entry user
CREATE USER USER1 IDENTIFIED BY User1_2026# QUOTA UNLIMITED ON USERS;
CREATE USER USER2 IDENTIFIED BY User2_2026#;

GRANT CREATE SESSION, CREATE TABLE, CREATE SEQUENCE, CREATE VIEW,
      CREATE PROCEDURE, CREATE TRIGGER
  TO USER1;
GRANT CREATE SESSION TO USER2;

-- Part (c): ALTER USER on USER2 (password expires at next login)
ALTER USER USER2 PASSWORD EXPIRE;

-- Part (c): current session info
SELECT USERNAME, SID, SERIAL#
  FROM V$SESSION
 WHERE SID = TO_NUMBER(SYS_CONTEXT('USERENV', 'SID'));
