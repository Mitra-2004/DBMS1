-- Run in a disposable database. Standard SQL example.
CREATE TABLE lab_having_sales (region VARCHAR(20), amount INTEGER);
INSERT INTO lab_having_sales VALUES ('North', 60);
INSERT INTO lab_having_sales VALUES ('North', 50);
INSERT INTO lab_having_sales VALUES ('South', 90);
INSERT INTO lab_having_sales VALUES ('South', 5);
-- WHERE filters rows before grouping; HAVING filters groups afterward.
-- Expected: North, 110. South has only 90 after row filtering.
SELECT region, SUM(amount) AS total
FROM lab_having_sales
WHERE amount >= 10
GROUP BY region
HAVING SUM(amount) >= 100;
-- Contrast with counting qualifying rows rather than summing amounts.
-- Expected: North, 2. South has only one qualifying row.
SELECT region, COUNT(*) AS qualifying_rows
FROM lab_having_sales
WHERE amount >= 10
GROUP BY region
HAVING COUNT(*) >= 2;
DROP TABLE lab_having_sales;
