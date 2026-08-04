SELECT
  p.p_partkey
FROM part AS p
WHERE
  EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    WHERE
      ps.ps_partkey = p.p_partkey AND ps.ps_availqty > 10
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_partkey = p.p_partkey AND l.l_quantity > 1
  )
  AND EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    WHERE
      ps.ps_partkey = p.p_partkey AND ps.ps_supplycost < p.p_retailprice
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_partkey = p.p_partkey AND l.l_discount < 0.03
  )
  AND EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    WHERE
      ps.ps_partkey = p.p_partkey
      AND ps.ps_suppkey IN (
        SELECT
          s_suppkey
        FROM supplier
        WHERE
          s_acctbal > 0
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_partkey = p.p_partkey
      AND l.l_orderkey IN (
        SELECT
          o_orderkey
        FROM orders
        WHERE
          o_orderstatus = 'F'
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    WHERE
      ps.ps_partkey = p.p_partkey
      AND ps.ps_suppkey IN (
        SELECT
          s_suppkey
        FROM supplier
        WHERE
          s_nationkey IN (
            SELECT
              n_nationkey
            FROM nation
            WHERE
              n_regionkey = 1
          )
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_partkey = p.p_partkey AND l.l_shipmode IN ('AIR', 'RAIL')
  )
  AND EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    WHERE
      ps.ps_partkey = p.p_partkey AND ps.ps_availqty BETWEEN 1 AND 999
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_partkey = p.p_partkey AND l.l_tax < 0.05
  )
  AND EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    WHERE
      ps.ps_partkey = p.p_partkey AND ps.ps_comment LIKE '%special%'
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_partkey = p.p_partkey AND l.l_returnflag IN ('A', 'N')
  );
