WITH a AS (
  SELECT
    l_orderkey,
    l_partkey,
    l_suppkey
  FROM lineitem
  WHERE
    l_shipdate < CAST('1995-01-01' AS DATE)
), b AS (
  SELECT
    x.l_orderkey,
    x.l_partkey,
    y.l_suppkey
  FROM a AS x
  JOIN a AS y
    ON x.l_orderkey = y.l_orderkey AND x.l_partkey = y.l_partkey
), c AS (
  SELECT
    x.l_orderkey,
    y.l_partkey,
    x.l_suppkey
  FROM b AS x
  JOIN b AS y
    ON x.l_orderkey = y.l_orderkey AND x.l_suppkey = y.l_suppkey
)
SELECT
  COUNT(*)
FROM c
UNION ALL
SELECT
  COUNT(*)
FROM c;
