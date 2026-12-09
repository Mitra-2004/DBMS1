-- MySQL 8+; synthetic standalone data.
WITH marks AS (SELECT 'A' AS student, 90 AS score UNION ALL SELECT 'B', 90 UNION ALL SELECT 'C', 80)
SELECT student, score, RANK() OVER (ORDER BY score DESC) AS competition_rank,
 DENSE_RANK() OVER (ORDER BY score DESC) AS dense_rank
FROM marks ORDER BY score DESC, student;
-- Expected ranks: 1, 1, 3; dense ranks: 1, 1, 2.

-- Deterministic row numbering requires a tie-breaker:
WITH marks AS (SELECT 'A' AS student, 90 AS score UNION ALL SELECT 'B', 90 UNION ALL SELECT 'C', 80)
SELECT student, ROW_NUMBER() OVER (ORDER BY score DESC, student) AS row_num FROM marks ORDER BY row_num;
-- Expected: A=1, B=2, C=3.

-- Rankings restart for each department using PARTITION BY.
WITH marks AS (
 SELECT 'CS' AS dept, 'A' AS student, 90 AS score UNION ALL
 SELECT 'CS', 'B', 80 UNION ALL SELECT 'IT', 'C', 85
)
SELECT dept, student, score, DENSE_RANK() OVER (PARTITION BY dept ORDER BY score DESC) AS dept_rank
FROM marks ORDER BY dept, dept_rank, student;
-- Expected: CS A=1, CS B=2, IT C=1.
