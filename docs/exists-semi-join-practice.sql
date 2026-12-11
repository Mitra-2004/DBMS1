-- MySQL 8+: self-contained synthetic example.
WITH customers AS (
 SELECT 1 id UNION ALL SELECT 2 UNION ALL SELECT 3
), orders AS (
 SELECT 10 id, 1 customer_id UNION ALL
 SELECT 11, 1 UNION ALL SELECT 12, 2
)
SELECT c.id FROM customers c
WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.id)
ORDER BY c.id;
-- Expected customer IDs: 1, 2, once each.
-- An ordinary inner join would return customer 1 twice.
