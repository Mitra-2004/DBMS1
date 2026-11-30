-- Use a disposable database. Expected rows: (1, 10), (2, NULL).
CREATE TABLE lab_join_customer (id INTEGER PRIMARY KEY);
CREATE TABLE lab_join_order (id INTEGER PRIMARY KEY, customer_id INTEGER);
INSERT INTO lab_join_customer VALUES (1);
INSERT INTO lab_join_customer VALUES (2);
INSERT INTO lab_join_order VALUES (10, 1);
SELECT c.id, o.id FROM lab_join_customer c LEFT JOIN lab_join_order o ON c.id = o.customer_id ORDER BY c.id;
-- COUNT(o.id) ignores NULL; COUNT(*) counts both output rows.
