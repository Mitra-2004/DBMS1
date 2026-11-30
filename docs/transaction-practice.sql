-- Run in a disposable database with autocommit disabled.
-- Create and commit the fixture before practicing rollback.
CREATE TABLE lab_balance (id INTEGER PRIMARY KEY, amount INTEGER NOT NULL);
INSERT INTO lab_balance VALUES (1, 100);
INSERT INTO lab_balance VALUES (2, 50);
COMMIT;
UPDATE lab_balance SET amount = amount - 20 WHERE id = 1;
UPDATE lab_balance SET amount = amount + 20 WHERE id = 2;
SELECT SUM(amount) FROM lab_balance; -- expected 150
ROLLBACK;
SELECT * FROM lab_balance ORDER BY id; -- expected 100 and 50
