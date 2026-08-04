SELECT
  COUNT(*)
FROM part AS p
WHERE
  EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    JOIN supplier AS s
      ON s.s_suppkey = ps.ps_suppkey
    WHERE
      ps.ps_partkey = p.p_partkey
      AND (
        s.s_nationkey = p.p_size OR ps.ps_supplycost < p.p_retailprice
      )
  )
  AND NOT p.p_partkey IN (
    SELECT
      l.l_partkey
    FROM lineitem AS l
    WHERE
      l.l_shipdate < CAST('1994-01-01' AS DATE) OR l.l_quantity > p.p_size
  );
