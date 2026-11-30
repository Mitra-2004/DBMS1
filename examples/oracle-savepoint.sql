-- Oracle SQL Developer script mode, disposable schema only.
-- DDL implicitly commits; create the table before the transaction exercise.
CREATE TABLE lab_savepoint_demo (id NUMBER PRIMARY KEY, balance NUMBER NOT NULL);
INSERT INTO lab_savepoint_demo VALUES (1, 100);
COMMIT;
UPDATE lab_savepoint_demo SET balance = 80 WHERE id = 1;
SAVEPOINT before_second_change;
UPDATE lab_savepoint_demo SET balance = 50 WHERE id = 1;
ROLLBACK TO before_second_change;
SELECT balance FROM lab_savepoint_demo WHERE id = 1; -- expected 80
ROLLBACK;
SELECT balance FROM lab_savepoint_demo WHERE id = 1; -- expected 100
