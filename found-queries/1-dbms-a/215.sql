WITH a AS (
  SELECT
    l_orderkey AS k
  FROM lineitem
  WHERE
    l_shipdate < CAST('1995-01-01' AS DATE)
), b AS (
  SELECT
    o_orderkey AS k
  FROM orders
  WHERE
    o_orderpriority IN ('1-URGENT', '2-HIGH')
), c AS (
  SELECT
    l_orderkey AS k
  FROM lineitem
  WHERE
    l_returnflag = 'R'
)
SELECT
  COUNT(*)
FROM (
  (
    SELECT
      k
    FROM a
    INTERSECT
    SELECT
      k
    FROM b
  )
  EXCEPT
  (
    SELECT
      k
    FROM c
    INTERSECT
    SELECT
      k
    FROM b
  )
) AS s;
