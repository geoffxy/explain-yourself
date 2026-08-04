WITH c0 AS (
  SELECT
    o_orderkey AS k
  FROM orders
  WHERE
    o_orderdate >= '1995-01-01'
), c1 AS (
  SELECT
    k
  FROM c0
  UNION ALL
  SELECT
    k
  FROM c0
), c2 AS (
  SELECT
    k
  FROM c1
  UNION ALL
  SELECT
    k
  FROM c1
), c3 AS (
  SELECT
    k
  FROM c2
  UNION ALL
  SELECT
    k
  FROM c2
), c4 AS (
  SELECT
    k
  FROM c3
  UNION ALL
  SELECT
    k
  FROM c3
), c5 AS (
  SELECT
    k
  FROM c4
  UNION ALL
  SELECT
    k
  FROM c4
), c6 AS (
  SELECT
    k
  FROM c5
  UNION ALL
  SELECT
    k
  FROM c5
), c7 AS (
  SELECT
    k
  FROM c6
  UNION ALL
  SELECT
    k
  FROM c6
), c8 AS (
  SELECT
    k
  FROM c7
  UNION ALL
  SELECT
    k
  FROM c7
), c9 AS (
  SELECT
    k
  FROM c8
  UNION ALL
  SELECT
    k
  FROM c8
), c10 AS (
  SELECT
    k
  FROM c9
  UNION ALL
  SELECT
    k
  FROM c9
)
SELECT
TOP 10
  a.k
FROM c10 AS a
WHERE
  a.k IN (
    SELECT
      b.k
    FROM c10 AS b
  );
