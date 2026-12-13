SELECT
  COUNT(*)
FROM orders AS o
WHERE
  EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey
      AND l.l_partkey IN (
        SELECT
          ps_partkey
        FROM partsupp AS ps
        WHERE
          ps.ps_suppkey = l.l_suppkey AND ps.ps_availqty > l.l_quantity
      )
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey
      AND l.l_partkey IN (
        SELECT
          ps_partkey
        FROM partsupp AS ps
        WHERE
          ps.ps_suppkey = l.l_suppkey AND ps.ps_supplycost > o.o_totalprice / 1000
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM customer AS c
    WHERE
      c.c_custkey = o.o_custkey
      AND c.c_nationkey IN (
        SELECT
          s_nationkey
        FROM supplier AS s
        WHERE
          s.s_acctbal > c.c_acctbal
      )
  )
  AND (
    o.o_orderkey IN (
      SELECT
        l_orderkey
      FROM lineitem
      GROUP BY
        l_orderkey
      HAVING
        COUNT(DISTINCT l_suppkey) > 2
    )
    OR o.o_custkey IN (
      SELECT
        c_custkey
      FROM customer
      WHERE
        c_acctbal > (
          SELECT
            AVG(s_acctbal)
          FROM supplier
          WHERE
            s_nationkey = c_nationkey
        )
    )
  );
