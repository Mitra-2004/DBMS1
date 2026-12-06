-- Portable SQLite/PostgreSQL-style read-only exercise.
WITH sample AS (
 SELECT 1 AS customer_id UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT NULL
)
SELECT COUNT(*) AS rows_total, COUNT(customer_id) AS known_ids,
 COUNT(DISTINCT customer_id) AS distinct_known_ids FROM sample;
-- Expected: 4, 3, 2. COUNT(DISTINCT ...) excludes NULL.
-- Oracle versions requiring FROM dual need that clause on each literal SELECT.
