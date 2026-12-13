SELECT
  COUNT(*)
FROM (
  SELECT
    o.o_orderkey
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
  INTERSECT
  SELECT
    o.o_orderkey
  FROM orders AS o
  WHERE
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
      FROM customer AS c
      WHERE
        c_acctbal > (
          SELECT
            AVG(s_acctbal)
          FROM supplier
          WHERE
            s_nationkey = c.c_nationkey
        )
    )
  INTERSECT
  SELECT
    o.o_orderkey
  FROM orders AS o
  WHERE
    EXISTS(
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
    AND EXISTS(
      SELECT
        1
      FROM lineitem AS l
      WHERE
        l.l_orderkey = o.o_orderkey
        AND l.l_suppkey IN (
          SELECT
            ps_suppkey
          FROM partsupp AS ps
          WHERE
            ps.ps_partkey = l.l_partkey
        )
    )
  INTERSECT
  SELECT
    o.o_orderkey
  FROM orders AS o
  WHERE
    EXISTS(
      SELECT
        1
      FROM lineitem AS l
      GROUP BY
        l.l_orderkey
      HAVING
        l.l_orderkey = o.o_orderkey AND SUM(l.l_quantity) > o.o_totalprice / 1000
    )
  INTERSECT
  SELECT
    o.o_orderkey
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
            p_partkey
          FROM part AS p
          WHERE
            p.p_retailprice > l.l_extendedprice / 100
        )
    )
    OR EXISTS(
      SELECT
        1
      FROM customer AS c
      WHERE
        c.c_custkey = o.o_custkey
        AND c.c_nationkey IN (
          SELECT
            n_nationkey
          FROM nation
          WHERE
            n_regionkey < 3
        )
    )
  INTERSECT
  SELECT
    o.o_orderkey
  FROM orders AS o
  WHERE
    o.o_custkey IN (
      SELECT
        c.c_custkey
      FROM customer AS c
      WHERE
        EXISTS(
          SELECT
            1
          FROM supplier AS s
          WHERE
            s.s_nationkey = c.c_nationkey AND s.s_acctbal > c.c_acctbal
        )
    )
    AND NOT o.o_orderkey IN (
      SELECT
        l_orderkey
      FROM lineitem AS l
      WHERE
        l.l_discount > (
          SELECT
            AVG(l2.l_discount)
          FROM lineitem AS l2
          WHERE
            l2.l_partkey = l.l_partkey
        )
    )
  INTERSECT
  SELECT
    o.o_orderkey
  FROM orders AS o
  WHERE
    EXISTS(
      SELECT
        1
      FROM lineitem AS l
      WHERE
        l.l_orderkey = o.o_orderkey
        AND (l.l_suppkey, l.l_partkey) IN (
          SELECT
            ps_suppkey,
            ps_partkey
          FROM partsupp
          WHERE
            ps_availqty > 100
        )
    )
    AND o.o_totalprice > ALL (
      SELECT
        AVG(o2.o_totalprice)
      FROM orders AS o2
      WHERE
        o2.o_custkey = o.o_custkey
      GROUP BY
        o2.o_orderstatus
    )
  INTERSECT
  SELECT
    o.o_orderkey
  FROM orders AS o
  WHERE
    o.o_orderkey IN (
      SELECT
        l.l_orderkey
      FROM lineitem AS l
      WHERE
        l.l_quantity > ANY (
          SELECT
            ps_availqty
          FROM partsupp AS ps
          WHERE
            ps.ps_partkey = l.l_partkey AND ps.ps_suppkey = l.l_suppkey
        )
    )
    AND EXISTS(
      SELECT
        1
      FROM customer AS c
      WHERE
        c.c_custkey = o.o_custkey AND c.c_acctbal < o.o_totalprice
    )
  INTERSECT
  SELECT
    o.o_orderkey
  FROM orders AS o
  WHERE
    EXISTS(
      SELECT
        1
      FROM lineitem AS l
      WHERE
        l.l_orderkey = o.o_orderkey
        AND EXISTS(
          SELECT
            1
          FROM part AS p
          WHERE
            p.p_partkey = l.l_partkey
            AND p.p_size IN (
              SELECT
                s_nationkey
              FROM supplier
              WHERE
                s_suppkey = l.l_suppkey
            )
        )
    )
    AND NOT EXISTS(
      SELECT
        1
      FROM lineitem AS l
      WHERE
        l.l_orderkey = o.o_orderkey AND l.l_receiptdate < l.l_commitdate
    )
  INTERSECT
  SELECT
    o.o_orderkey
  FROM orders AS o
  WHERE
    o.o_custkey IN (
      SELECT
        c.c_custkey
      FROM customer AS c
      WHERE
        c.c_nationkey IN (
          SELECT
            s.s_nationkey
          FROM supplier AS s
          GROUP BY
            s.s_nationkey
          HAVING
            AVG(s.s_acctbal) > c.c_acctbal
        )
    )
    OR o.o_orderkey IN (
      SELECT
        l_orderkey
      FROM lineitem AS l
      GROUP BY
        l_orderkey
      HAVING
        MAX(l_discount) > (
          SELECT
            AVG(l_discount)
          FROM lineitem AS l2
          WHERE
            l2.l_suppkey = MIN(l.l_suppkey)
        )
    )
  INTERSECT
  SELECT
    o.o_orderkey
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
            ps.ps_suppkey IN (
              SELECT
                s_suppkey
              FROM supplier AS s
              WHERE
                s.s_nationkey = o.o_custkey % 25
            )
        )
    )
) AS x;
