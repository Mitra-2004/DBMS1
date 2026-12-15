# Composite index practice (MySQL 8)

In a disposable schema, create `CREATE TABLE idx_demo (id INT PRIMARY KEY, region VARCHAR(20), score INT, INDEX ix_region_score(region, score));`. Insert synthetic rows with varied regions and scores. Compare `EXPLAIN SELECT * FROM idx_demo WHERE region='West' AND score>=50;` with `EXPLAIN SELECT * FROM idx_demo WHERE score>=50;`. The leading region column can support a region equality plus score range. The second query may scan instead; optimizer choices depend on data and statistics. Drop only the disposable table afterward.
