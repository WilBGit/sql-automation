-- PostgreSQL table with duplicate index reporting script
-- Run as: psql -f scripts/report-postgresql-duplicate-keys.sql
--
-- Reads pg_catalog.constraint and pg_index to identify non-primary, 
-- non-unique indexes on same columns without scanning table rows.

\set ONSETSQL OFF
\echo "Report PostgreSQL tables with duplicate keys"
\echo "============================================="

SELECT 
    t.relname as table_name,
    idx.indrelid::regclass,
    idx.indexname,
    ind.subindex,
    a.attname as column_name
FROM 
    pg_class c1 JOIN 
    pg_index i ON c1.oid = i.indid
WHERE 
    pg_namespace_nspname = 'public'
    AND NOT EXISTS (SELECT 1 FROM pg_indexes WHERE indexname IN ('_pg_temp'))
ORDER BY table_name, column_name;
