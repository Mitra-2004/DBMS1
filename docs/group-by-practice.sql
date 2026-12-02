-- MySQL 8+; standalone synthetic example, no persistent tables.
WITH orders AS (
 SELECT 1 AS customer_id, 100 AS amount
 UNION ALL SELECT 1, 200
 UNION ALL SELECT 2, 50
)
SELECT customer_id, COUNT(*) AS order_count, SUM(amount) AS total_amount
FROM orders
GROUP BY customer_id
HAVING SUM(amount) >= 100;
-- Expected: customer 1, 2 orders, total 300.
