-- MySQL 8+ or SQLite; synthetic order/payment data.
WITH orders AS (SELECT 1 AS order_id, 100 AS amount UNION ALL SELECT 2, 200),
payments AS (SELECT 1 AS order_id, 40 AS paid UNION ALL SELECT 1, 60 UNION ALL SELECT 2, 200)
SELECT SUM(o.amount) AS duplicated_order_total, SUM(p.paid) AS payments_total
FROM orders o JOIN payments p ON o.order_id = p.order_id;
-- Expected: 400, 300. The first order is repeated by the join.

WITH orders AS (SELECT 1 AS order_id, 100 AS amount UNION ALL SELECT 2, 200),
payments AS (SELECT 1 AS order_id, 40 AS paid UNION ALL SELECT 1, 60 UNION ALL SELECT 2, 200),
payment_totals AS (SELECT order_id, SUM(paid) AS paid FROM payments GROUP BY order_id)
SELECT SUM(o.amount) AS order_total, SUM(COALESCE(p.paid, 0)) AS paid_total
FROM orders o LEFT JOIN payment_totals p ON o.order_id = p.order_id;
-- Expected: 300, 300. Aggregate the many-side to one row per order before joining.
