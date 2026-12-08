-- MySQL 8+: conditional aggregation with missing values.
WITH samples AS (
    SELECT 'A' AS team, 10 AS score
    UNION ALL SELECT 'A', NULL
    UNION ALL SELECT 'A', 0
    UNION ALL SELECT 'B', NULL
)
SELECT team, COUNT(*) AS total_rows, COUNT(score) AS known_scores,
       SUM(CASE WHEN score > 0 THEN 1 ELSE 0 END) AS positive_scores,
       AVG(score) AS average_known_score
FROM samples
GROUP BY team
ORDER BY team;
-- Expected: A -> 3, 2, 1, 5; B -> 1, 0, 0, NULL.
