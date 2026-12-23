# SQL Automation

Practical SQL automation scripts. New files are added only after duplicate, safety, and dialect checks. Scripts default to read-only or preview behavior.

`report-postgresql-tables-without-primary-key.sql` lists ordinary and partitioned user tables without a primary key. It targets PostgreSQL 12 and later and reads system catalogs only.

```sql
-- Run scripts/report-postgresql-tables-without-primary-key.sql in PostgreSQL.
```

`report-postgresql-long-running-queries.sql` lists active sessions running at least five minutes from `pg_stat_activity` without returning query text. It targets PostgreSQL 12 and later and is read-only.

```sql
-- Run scripts/report-postgresql-long-running-queries.sql in PostgreSQL.
```

`report-postgresql-unused-indexes.sql` lists non-primary, non-unique indexes with zero recorded scans. It targets PostgreSQL 12 and later and is read-only; statistics reset time and workload history must be reviewed before any index change.

```sql
-- Run scripts/report-postgresql-unused-indexes.sql in PostgreSQL.
```
