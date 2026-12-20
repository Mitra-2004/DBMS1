-- MySQL 8+ or SQLite; synthetic employee data.
WITH employees AS (
 SELECT 1 AS id, 'A' AS dept, 80 AS score
 UNION ALL SELECT 2, 'A', 100
 UNION ALL SELECT 3, 'B', 90
 UNION ALL SELECT 4, 'B', 70
 UNION ALL SELECT 5, 'C', 60
)
SELECT e.id, e.dept, e.score
FROM employees e
WHERE e.score > (
 SELECT AVG(peer.score) FROM employees peer WHERE peer.dept = e.dept
)
ORDER BY e.id;
-- Expected IDs: 2 and 3. A single-member department has no above-average member.
-- The inner query uses the outer row's department rather than the overall average.
