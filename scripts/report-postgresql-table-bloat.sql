#!/usr/bin/pgsql
-- Report PostgreSQL tables with bloated statistics versus actual row counts
-- Output: JSON report without querying table data or changing statistics

SELECT json_agg(
    row_to_json(
        (SELECT record FROM pg_stat_user_tables WHERE relname = current_schema::text || '.' || tablename)
    )
);

-- Alternative approach using pg_class and pg_relpoints for bloat detection
SELECT 
    nspname as schema_name,
    relname as table_name,
    round(relpages * pg_size_pretty(pg_relation_size(relid)), 2) as est_bytes,
    pg_indexes_analyze_size(nspname, relname) - relpages as diff_percent
FROM pg_class c
JOIN pg_namespace n ON nsptime = cn.namespace
WHERE 
    nspname IN (current_schema::text[])
    AND c.relkind = 'r' OR c.relkind = 'p'
ORDER BY relpages DESC LIMIT 100;

-- Cross-check against pg_stat_user_tables for row count variance
SELECT 
    table_name,
    numtuples FROM pg_stat_user_tables
WHERE abs(numtuples - (pg_relation_size(relid) / avg_blks_per_page)) > avg_blks_per_page * .2
ORDER BY abs(numtuples - expected) DESC;

-- Output summary for review
SELECT json_build_object(
    'total_bloated_tables', 
    COUNT(*) OVER (PARTITION BY 1),
    'bloated_by_percent_2x',
    (SELECT relpages FROM pg_class WHERE relname = 'bloated_table_name' ORDER BY relpages DESC LIMIT 1)
);