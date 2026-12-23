-- Title: Report PostgreSQL long-running active queries
-- Purpose: Read active PostgreSQL sessions running at least five minutes without exposing query text.
-- Target dialect: PostgreSQL 12 and later. Uses pg_stat_activity; not portable to other dialects.
-- Safe by default: SELECT only. The current session is excluded and results are limited to 100 rows.

SELECT
    pid,
    usename AS role_name,
    datname AS database_name,
    application_name,
    state,
    EXTRACT(EPOCH FROM (clock_timestamp() - query_start))::bigint AS runtime_seconds,
    wait_event_type,
    wait_event,
    backend_type
FROM pg_catalog.pg_stat_activity
WHERE pid <> pg_backend_pid()
  AND query_start IS NOT NULL
  AND state <> 'idle'
  AND clock_timestamp() - query_start >= INTERVAL '5 minutes'
ORDER BY query_start
LIMIT 100;
