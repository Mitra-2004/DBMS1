-- MySQL 8+ or SQLite 3.25+; synthetic data only.
WITH sales AS (
 SELECT 1 AS id, '2026-01-01' AS sale_date, 100 AS amount
 UNION ALL SELECT 2, '2026-01-01', 50
 UNION ALL SELECT 3, '2026-01-02', 75
)
SELECT id, sale_date, amount,
 SUM(amount) OVER (ORDER BY sale_date, id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM sales ORDER BY sale_date, id;
-- Expected running totals: 100, 150, 225.
-- The ID resolves date ties; ROWS explicitly accumulates rows one at a time.
