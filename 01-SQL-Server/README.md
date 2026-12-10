# 01 — SQL Server

This section demonstrates practical T-SQL patterns against a small sales-order domain.

## Run order

1. Execute `01-schema.sql` in a development SQL Server database.
2. Execute `02-sample-data.sql`.
3. Execute `03-query-examples.sql`.
4. Execute `04-stored-procedures.sql`.

## Skills demonstrated

- Normalized relational tables, primary keys, foreign keys, constraints, and useful indexes.
- Multi-table joins and aggregation.
- Common table expressions (CTEs), ranking, and running totals using window functions.
- Parameterized stored procedures and date-range filtering.
- SARGable date predicates and basic execution-plan review considerations.

## Performance review checklist

- Capture the actual execution plan and compare estimated versus actual row counts.
- Check logical reads with `SET STATISTICS IO, TIME ON`.
- Verify predicates remain SARGable; avoid wrapping indexed date columns in functions.
- Add or adjust indexes only after examining workload, selectivity, and write overhead.
- Re-test with representative data volumes; tiny demo data is not a meaningful benchmark.

The examples target SQL Server 2019+ and use fictional data.
