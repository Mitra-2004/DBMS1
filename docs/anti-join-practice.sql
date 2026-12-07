-- Run in a disposable database. Oracle-compatible example.
-- Expected: customer 2, who has no matching order.
WITH customers AS (SELECT 1 id FROM dual UNION ALL SELECT 2 FROM dual),
orders AS (SELECT 1 customer_id FROM dual UNION ALL SELECT NULL FROM dual)
SELECT c.id FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.id);
-- NOT IN can return no rows if its subquery contains NULL.
-- Replace NOT EXISTS with a NOT IN subquery to compare results.
