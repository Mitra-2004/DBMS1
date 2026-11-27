# Join cardinality practice

Run in a disposable SQLite database.

```sql
CREATE TABLE department(id INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE employee(id INTEGER PRIMARY KEY, dept_id INTEGER REFERENCES department(id));
INSERT INTO department VALUES (1,'IT'),(2,'HR');
INSERT INTO employee VALUES (1,1),(2,1);
SELECT d.name, COUNT(e.id) AS employees
FROM department d LEFT JOIN employee e ON e.dept_id=d.id
GROUP BY d.id,d.name ORDER BY d.id;
```

Expected counts: IT 2, HR 0. Replace COUNT(e.id) with COUNT(*) to observe why the unmatched department would incorrectly count as one employee. An inner join removes HR entirely. These expected results are derived from the example, not a recorded execution.
