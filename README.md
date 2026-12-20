# Database management systems lab notes

- [Viva and practical reference](viva): relational terminology, SQL commands, transactions, joins, indexing and MongoDB examples.
- [PL/SQL experiment notes](exp): Oracle procedural SQL concepts and annotated examples.

These files are study notes, not complete executable migration scripts. Use Oracle SQL Developer or SQL*Plus for PL/SQL, a MySQL client for MySQL examples, and mongosh for MongoDB commands. Syntax and transaction semantics differ between engines.

Practice in a disposable database with synthetic records. Review UPDATE and DELETE predicates before executing them, and do not run DROP against a database containing important data. Oracle DDL can implicitly commit transactions; do not assume a rollback will undo schema changes.

## SQL practice exercises

- [Transaction rollback](docs/transaction-practice.sql): compare balances before and after rollback.
- [Outer joins and NULL](docs/join-null-practice.sql): preserve customers without orders.

- [Aggregate NULL handling](docs/aggregate-null-practice.sql): compare row counts, known-value counts, and aggregate results for missing scores.
- [WHERE versus HAVING](docs/having-practice.sql): filter individual sales before grouping and filter regional totals after grouping.

- [Distinct counts](docs/count-distinct-practice.sql): distinguish total rows, non-null IDs and unique known IDs.

- [NULL-safe anti-joins](docs/anti-join-practice.sql): compare `NOT EXISTS` with `NOT IN` when orders contain missing customer IDs.

- [Window ranking and ties](docs/window-ranking-practice.sql): compare competition ranks, dense ranks and deterministic row numbering in MySQL 8+.

- [Running totals](docs/running-total-practice.sql): use ordered window frames with deterministic ties.
- [Join fan-out](docs/join-fanout-practice.sql): aggregate child records before joining to avoid inflated totals.
- [Correlated subqueries](docs/correlated-subquery-practice.sql): compare each record with its group's average.

## Reproducible SQL results

Use an explicit `ORDER BY` when comparing exercise output with expected rows. Without it, row order is not guaranteed. For ranking exercises, keep the ranking expression separate from the final display order so that a tie-breaker does not accidentally remove ties.

## Safe parameter binding

When adapting these examples to application code, bind user-supplied values using the database driver's parameter API rather than concatenating SQL strings. Table names and sort directions usually cannot be bound as values; select those from an explicit allowlist. Use a disposable database to practice.
