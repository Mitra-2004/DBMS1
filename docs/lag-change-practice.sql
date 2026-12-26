-- SQLite 3.25+ or MySQL 8+: compare the current month with the preceding row.
WITH sales AS (
  SELECT '2026-01' AS month_key, 100 AS amount UNION ALL
  SELECT '2026-02', 120 UNION ALL SELECT '2026-03', 90
), previous AS (
  SELECT month_key, amount, LAG(amount) OVER (ORDER BY month_key) AS prior_amount
  FROM sales
)
SELECT month_key, amount, prior_amount, amount - prior_amount AS change_amount
FROM previous ORDER BY month_key;
-- Expected changes: NULL, 20, -30.
-- LAG compares previous existing rows, not necessarily adjacent calendar months.
