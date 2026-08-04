WITH z AS (
  SELECT
    l_orderkey AS k,
    l_partkey AS a,
    l_suppkey AS b
  FROM lineitem
  WHERE
    l_shipdate < CAST('1994-01-01' AS DATE)
  EXCEPT
  SELECT
    o_orderkey,
    o_custkey,
    o_custkey
  FROM orders
  WHERE
    o_orderdate < CAST('1994-01-01' AS DATE)
)
SELECT
  COUNT(*)
FROM z
WHERE
  a IN (
    SELECT
      b
    FROM z AS z2
    WHERE
      z2.k = z.k
  )
  AND b IN (
    SELECT
      a
    FROM z AS z3
    WHERE
      z3.k = z.k
  );
