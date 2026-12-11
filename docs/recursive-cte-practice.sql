-- MySQL 8+: generate a five-row sequence without persistent tables.
WITH RECURSIVE seq(n) AS (
 SELECT 1
 UNION ALL
 SELECT n+1 FROM seq WHERE n < 5
)
SELECT n, n*n AS square FROM seq ORDER BY n;
-- Expected: (1,1), (2,4), (3,9), (4,16), (5,25).
-- The WHERE clause terminates recursion; removing it can hit the engine recursion limit.
