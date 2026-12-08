-- Oracle Unified Audit export for the previous month.
-- Run from SQL*Plus with an account authorized to query UNIFIED_AUDIT_TRAIL.
-- Output: audit_logs_last_month.csv in the current SQL*Plus working directory.

SET ECHO OFF
SET FEEDBACK OFF
SET HEADING ON
SET PAGESIZE 50000
SET LINESIZE 32767
SET TRIMSPOOL ON
SET TAB OFF
SET MARKUP CSV ON DELIMITER , QUOTE ON

SPOOL audit_logs_last_month.csv

SELECT
    TO_CHAR(event_timestamp, 'YYYY-MM-DD"T"HH24:MI:SS.FF3') AS event_timestamp,
    dbusername,
    action_name,
    object_schema,
    object_name,
    return_code,
    unified_audit_policies,
    userhost,
    client_program_name
FROM unified_audit_trail
WHERE event_timestamp >= ADD_MONTHS(SYSTIMESTAMP, -1)
  AND event_timestamp < SYSTIMESTAMP
ORDER BY event_timestamp;

SPOOL OFF
SET MARKUP CSV OFF
