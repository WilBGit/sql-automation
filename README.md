# SQL Automation

Practical SQL automation scripts. New files are added only after duplicate, safety, and dialect checks. Scripts default to read-only or preview behavior.

`report-postgresql-tables-without-primary-key.sql` lists ordinary and partitioned user tables without a primary key. It targets PostgreSQL 12 and later and reads system catalogs only.

```sql
-- Run scripts/report-postgresql-tables-without-primary-key.sql in PostgreSQL.
```
