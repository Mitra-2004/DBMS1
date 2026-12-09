-- MySQL 8+: distinguish missing values from zero without modifying data.
WITH scores AS (
 SELECT 1 AS id, 80 AS score UNION ALL
 SELECT 2, NULL UNION ALL SELECT 3, 0
)
SELECT id, score, COALESCE(score, 0) AS display_score,
       CASE WHEN score IS NULL THEN 'missing' ELSE 'recorded' END AS status
FROM scores ORDER BY id;
-- Expected display scores: 80, 0, 0; only ID 2 is missing.
-- Do not use COALESCE before AVG unless missing scores truly mean zero.
