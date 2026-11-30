-- Run in a disposable database. Tables use unique names to avoid collisions.
CREATE TABLE lab_department (id INT PRIMARY KEY, name VARCHAR(30));
CREATE TABLE lab_student (id INT PRIMARY KEY, department_id INT, FOREIGN KEY (department_id) REFERENCES lab_department(id));
INSERT INTO lab_department VALUES (1, 'Computing');
INSERT INTO lab_department VALUES (2, 'Electronics');
INSERT INTO lab_student VALUES (10, 1);
INSERT INTO lab_student VALUES (11, NULL);
-- Expected: one matched student.
SELECT s.id, d.name FROM lab_student s INNER JOIN lab_department d ON s.department_id = d.id;
-- Expected: two students, one with NULL department.
SELECT s.id, d.name FROM lab_student s LEFT JOIN lab_department d ON s.department_id = d.id ORDER BY s.id;
-- Expected: Computing = 1, Electronics = 0. COUNT(s.id) ignores NULL.
SELECT d.name, COUNT(s.id) FROM lab_department d LEFT JOIN lab_student s ON s.department_id = d.id GROUP BY d.name;
