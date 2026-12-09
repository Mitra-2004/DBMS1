-- MySQL 8+: running balance with deterministic ordering for tied dates.
WITH ledger AS (
 SELECT 1 AS id, '2026-01-01' AS posted, 100 AS delta UNION ALL
 SELECT 2, '2026-01-01', -30 UNION ALL
 SELECT 3, '2026-01-02', 20
)
SELECT id, posted, delta,
 SUM(delta) OVER (ORDER BY posted, id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS balance
FROM ledger ORDER BY posted, id;
-- Expected balances: 100, 70, 90.
-- Explicit ROWS and unique ordering avoid ambiguous peer ordering.
