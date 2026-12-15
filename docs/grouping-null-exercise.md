# Grouping missing categories (MySQL 8)

Try `SELECT region, COUNT(*) AS n, COUNT(region) AS known FROM (SELECT 'West' AS region UNION ALL SELECT NULL UNION ALL SELECT NULL) AS sample GROUP BY region;`. Expected groups: West has n=1 and known=1; NULL has n=2 and known=0. SQL groups missing category values together even though ordinary equality with NULL is unknown. Use `IS NULL` to filter missing categories. Add explicit ordering if display order matters.
