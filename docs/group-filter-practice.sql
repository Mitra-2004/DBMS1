-- Run in a disposable SQL database (SQLite compatible).
WITH scores AS (SELECT 'A' AS team, 10 AS score UNION ALL SELECT 'A', 20 UNION ALL SELECT 'B', 5)
SELECT team, AVG(score) AS average_score FROM scores WHERE score >= 10 GROUP BY team HAVING AVG(score) >= 15;
-- Expected: A, 15. WHERE filters rows before grouping; HAVING filters groups.
