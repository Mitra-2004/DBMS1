# Transaction practice

Use a disposable SQLite database for this exercise; Oracle and MySQL transaction syntax differs.

```sql
CREATE TABLE accounts (id INTEGER PRIMARY KEY, balance INTEGER NOT NULL CHECK(balance >= 0));
INSERT INTO accounts VALUES (1,100),(2,50);
BEGIN;
UPDATE accounts SET balance = balance - 20 WHERE id = 1;
UPDATE accounts SET balance = balance + 20 WHERE id = 2;
SELECT SUM(balance) FROM accounts;
ROLLBACK;
SELECT * FROM accounts ORDER BY id;
```

The sum should remain 150 and rollback should restore balances 100 and 50. Repeat with COMMIT instead of ROLLBACK; expected balances are 80 and 70. Try a transfer exceeding the source balance and explicitly roll back the transaction after the constraint error. Do not assume a statement error automatically rolls back every earlier statement.
