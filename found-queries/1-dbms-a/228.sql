SELECT
  COUNT(*)
FROM (
  SELECT
    l_orderkey,
    l_partkey,
    l_suppkey,
    ROW_NUMBER() OVER (PARTITION BY l_partkey ORDER BY l_shipdate) AS rn
  FROM lineitem
) AS s
JOIN partsupp AS ps
  ON ps.ps_partkey = s.l_partkey AND ps.ps_suppkey = s.l_suppkey
WHERE
  rn = 1
  AND EXISTS(
    SELECT
      1
    FROM orders AS o
    WHERE
      o.o_orderkey = s.l_orderkey AND o.o_totalprice > ps.ps_supplycost
  );
