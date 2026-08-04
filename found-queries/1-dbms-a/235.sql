SELECT
  COUNT(*)
FROM (
  SELECT
    l_suppkey,
    l_partkey,
    l_returnflag,
    SUM(l_quantity) AS q
  FROM lineitem
  GROUP BY
    GROUPING SETS (
      (l_suppkey, l_partkey),
      (l_suppkey, l_returnflag),
      (l_partkey, l_returnflag),
      ()
    )
) AS g
WHERE
  q > (
    SELECT
      AVG(l_quantity)
    FROM lineitem
    WHERE
      l_suppkey = g.l_suppkey OR l_partkey = g.l_partkey
  );
