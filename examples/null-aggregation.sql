-- Run once in a disposable database.
CREATE TABLE lab_nullable_scores (id INT PRIMARY KEY, score INT);
INSERT INTO lab_nullable_scores VALUES (1, 80);
INSERT INTO lab_nullable_scores VALUES (2, NULL);
INSERT INTO lab_nullable_scores VALUES (3, 60);
-- Expected: 3 rows, 2 known scores, sum 140, average 70.
SELECT COUNT(*) AS total_rows, COUNT(score) AS known_scores,
       SUM(score) AS total_score, AVG(score) AS mean_score
FROM lab_nullable_scores;
-- Expected: one missing score.
SELECT id FROM lab_nullable_scores WHERE score IS NULL;
