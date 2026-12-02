-- SQLite-compatible standalone example.
WITH visits AS (SELECT 1 AS customer UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT NULL)
SELECT COUNT(*) AS visits, COUNT(customer) AS known_customers, COUNT(DISTINCT customer) AS unique_customers FROM visits;
-- Expected: 4, 3, 2. COUNT(DISTINCT ...) ignores NULL.
