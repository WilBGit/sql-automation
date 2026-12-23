-- Title: Report PostgreSQL indexes with no recorded scans
-- Purpose: Read PostgreSQL statistics and list non-primary, non-unique indexes whose scan count is zero.
-- Target dialect: PostgreSQL 12 and later. Uses PostgreSQL statistics and system catalogs; not portable to other dialects.
-- Safe by default: SELECT only. Statistics reset times and workload history must be reviewed before any index change.

SELECT
    s.schemaname AS schema_name,
    s.relname AS table_name,
    s.indexrelname AS index_name,
    s.idx_scan AS recorded_scans,
    pg_catalog.pg_relation_size(s.indexrelid) AS index_bytes,
    pg_catalog.pg_size_pretty(pg_catalog.pg_relation_size(s.indexrelid)) AS index_size
FROM pg_catalog.pg_stat_user_indexes AS s
JOIN pg_catalog.pg_index AS i
    ON i.indexrelid = s.indexrelid
WHERE s.idx_scan = 0
  AND NOT i.indisprimary
  AND NOT i.indisunique
ORDER BY pg_catalog.pg_relation_size(s.indexrelid) DESC,
         s.schemaname,
         s.relname,
         s.indexrelname
LIMIT 1000;