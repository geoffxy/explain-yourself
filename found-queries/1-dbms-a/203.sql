WITH q AS (
  SELECT
    l_orderkey,
    l_partkey,
    l_suppkey,
    SUM(l_quantity) AS qty
  FROM lineitem
  GROUP BY
    l_orderkey,
    l_partkey,
    l_suppkey
)
SELECT
  COUNT(*)
FROM q AS x
JOIN q AS y
  ON x.l_orderkey = y.l_orderkey
  AND (
    x.l_partkey = y.l_partkey OR x.l_suppkey = y.l_suppkey
  );
