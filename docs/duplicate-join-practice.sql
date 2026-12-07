-- Oracle SQL: two matching orders yield two rows for one customer.
WITH customers AS (SELECT 1 id FROM dual),
orders AS (SELECT 1 customer_id, 10 amount FROM dual UNION ALL SELECT 1, 20 FROM dual)
SELECT c.id, COUNT(*) order_count, SUM(o.amount) total_amount
FROM customers c JOIN orders o ON o.customer_id = c.id GROUP BY c.id;
-- Expected: id 1, count 2, total 30. Counting joined rows is not counting distinct customers.

-- Compare counting joined rows with counting distinct customers.
WITH customers AS (SELECT 1 id FROM dual),
orders AS (SELECT 1 customer_id FROM dual UNION ALL SELECT 1 FROM dual)
SELECT COUNT(*) joined_rows, COUNT(DISTINCT c.id) unique_customers
FROM customers c JOIN orders o ON o.customer_id = c.id;
-- Expected: joined_rows 2, unique_customers 1.
