-- SQLite or MySQL: preserve an undefined rate instead of inventing zero.
WITH funnel AS (
  SELECT 'Campus' AS source, 10 AS applicants, 3 AS hires UNION ALL
  SELECT 'Referral', 4, 0 UNION ALL SELECT 'Other', 0, 0
)
SELECT source, applicants, hires, 100.0 * hires / NULLIF(applicants, 0) AS hire_pct
FROM funnel ORDER BY source;
-- Expected: Campus 30.0; Other NULL; Referral 0.0.
-- NULL is undefined, whereas Referral's zero is a measured zero.
