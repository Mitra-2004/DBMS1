-- MySQL 8+; disposable CTE data.
WITH customers AS (SELECT 1 AS id UNION ALL SELECT 2),
orders AS (SELECT 1 AS customer_id)
SELECT id FROM customers c WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.id);
-- Expected: 2, the customer without an order.
