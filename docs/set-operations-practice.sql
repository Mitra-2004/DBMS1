-- Run in SQLite or MySQL 8+. No permanent tables are created.
WITH first_list AS (SELECT 1 AS id UNION ALL SELECT 1 UNION ALL SELECT 2),
     second_list AS (SELECT 2 AS id UNION ALL SELECT 3)
SELECT id FROM first_list UNION SELECT id FROM second_list ORDER BY id;
-- Expected: 1, 2, 3 (duplicates removed).
WITH first_list AS (SELECT 1 AS id UNION ALL SELECT 1 UNION ALL SELECT 2),
     second_list AS (SELECT 2 AS id UNION ALL SELECT 3)
SELECT id FROM first_list UNION ALL SELECT id FROM second_list ORDER BY id;
-- Expected: 1, 1, 2, 2, 3 (all input rows retained).
