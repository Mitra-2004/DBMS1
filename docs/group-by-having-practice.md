# GROUP BY and HAVING practice

Consider a synthetic orders table with columns department and amount. The query below reports departments whose total positive order amount exceeds 1000.

```sql
SELECT department, SUM(amount) AS total
FROM orders
WHERE amount > 0
GROUP BY department
HAVING SUM(amount) > 1000;
```

WHERE removes individual rows before aggregation; HAVING filters aggregated groups. Use a disposable practice database. This is an illustrative query, not an executed test.
