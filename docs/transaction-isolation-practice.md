# Transaction isolation practice

Use two sessions in a disposable database with a transactional storage engine. In session A, begin a transaction and update a synthetic row without committing. In session B, read that row at the configured isolation level. Record whether the read blocks, returns the previously committed value, or sees the uncommitted change. Roll back session A and repeat the read. The result depends on the database engine and isolation configuration; seeing an uncommitted value is a dirty read. This is a proposed exercise, not an executed test.
