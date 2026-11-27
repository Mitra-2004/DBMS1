# SQL NULL predicates

SQL uses three-valued logic: true, false and unknown. `WHERE` retains only true predicates. Compare nullable columns using `IS NULL` or `IS NOT NULL`, rather than `= NULL`.

For example, if a subquery contains NULL, `NOT IN` may evaluate to unknown even when no non-null value matches. A correlated `NOT EXISTS` is often appropriate for anti-joins; explicitly decide how to handle nullable outer keys.
