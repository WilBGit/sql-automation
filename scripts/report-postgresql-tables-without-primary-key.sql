-- Title: Report PostgreSQL tables without a primary key
-- Purpose: Read-only inventory of ordinary and partitioned tables that have no primary key.
-- Target dialect: PostgreSQL 12 and later. Uses PostgreSQL system catalogs; not portable to other dialects.
-- Safe by default: SELECT only. It excludes system schemas and returns at most 1,000 rows.

SELECT
    n.nspname AS schema_name,
    c.relname AS table_name
FROM pg_catalog.pg_class AS c
JOIN pg_catalog.pg_namespace AS n
    ON n.oid = c.relnamespace
WHERE c.relkind IN ('r', 'p')
  AND n.nspname NOT IN ('pg_catalog', 'information_schema')
  AND n.nspname NOT LIKE 'pg_toast%'
  AND NOT EXISTS (
      SELECT 1
      FROM pg_catalog.pg_index AS i
      WHERE i.indrelid = c.oid
        AND i.indisprimary
  )
ORDER BY n.nspname, c.relname
LIMIT 1000;
