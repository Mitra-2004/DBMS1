-- Disposable fixture: compare aggregate treatment of missing values.
CREATE TABLE lab_aggregate (id INTEGER PRIMARY KEY, score INTEGER);
INSERT INTO lab_aggregate VALUES (1, 10);
INSERT INTO lab_aggregate VALUES (2, NULL);
INSERT INTO lab_aggregate VALUES (3, 20);
SELECT COUNT(*) AS rows_total, COUNT(score) AS known_scores,
       SUM(score) AS total_score, AVG(score) AS mean_score
FROM lab_aggregate;
-- Expected: 3, 2, 30, 15. NULL is not a zero score.

-- A group containing only unknown scores has zero known values, but NULL SUM and AVG.
SELECT COUNT(score) AS known_scores, SUM(score) AS total_score, AVG(score) AS mean_score
FROM lab_aggregate WHERE id = 2;
-- Expected: 0, NULL, NULL.
