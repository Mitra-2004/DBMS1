# COUNT and nullable values

For a three-row table with values 10, 10 and NULL in column amount, COUNT(*) is 3, COUNT(amount) is 2, and COUNT(DISTINCT amount) is 1. SUM(amount) is 20. On an empty input without grouping, COUNT returns zero while SUM returns NULL. This distinction matters when building missing-data and completeness reports.
