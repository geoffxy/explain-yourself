SELECT
  COUNT(*)
FROM lineitem AS l
WHERE
  EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    WHERE
      ps.ps_partkey = l.l_partkey
      AND ps.ps_suppkey = l.l_suppkey
      AND (
        ps.ps_availqty > l.l_quantity OR ps.ps_supplycost < l.l_extendedprice
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM supplier AS s
    JOIN nation AS n
      ON n.n_nationkey = s.s_nationkey
    WHERE
      s.s_suppkey = l.l_suppkey
      AND (
        n.n_regionkey = 1 OR s.s_acctbal > l.l_discount
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM orders AS o
    JOIN customer AS c
      ON c.c_custkey = o.o_custkey
    WHERE
      o.o_orderkey = l.l_orderkey
      AND (
        c.c_nationkey = l.l_suppkey OR o.o_totalprice > l.l_extendedprice
      )
  )
INTERSECT
SELECT
  COUNT(*)
FROM lineitem AS l
WHERE
  EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    WHERE
      ps.ps_partkey = l.l_partkey
      AND ps.ps_suppkey = l.l_suppkey
      AND (
        ps.ps_availqty < l.l_quantity OR ps.ps_supplycost > l.l_discount
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM supplier AS s
    JOIN nation AS n
      ON n.n_nationkey = s.s_nationkey
    WHERE
      s.s_suppkey = l.l_suppkey AND (
        n.n_regionkey = 2 OR s.s_acctbal < l.l_tax
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM orders AS o
    JOIN customer AS c
      ON c.c_custkey = o.o_custkey
    WHERE
      o.o_orderkey = l.l_orderkey
      AND (
        c.c_nationkey <> l.l_suppkey OR o.o_totalprice < l.l_extendedprice
      )
  )
INTERSECT
SELECT
  COUNT(*)
FROM lineitem AS l
WHERE
  EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    WHERE
      ps.ps_partkey = l.l_partkey
      AND ps.ps_suppkey = l.l_suppkey
      AND (
        ps.ps_availqty > 100 OR ps.ps_supplycost < l.l_extendedprice
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM supplier AS s
    JOIN nation AS n
      ON n.n_nationkey = s.s_nationkey
    WHERE
      s.s_suppkey = l.l_suppkey AND (
        n.n_regionkey = 3 OR s.s_acctbal > 0
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM orders AS o
    JOIN customer AS c
      ON c.c_custkey = o.o_custkey
    WHERE
      o.o_orderkey = l.l_orderkey
      AND (
        c.c_acctbal > 0 OR o.o_totalprice > l.l_extendedprice
      )
  )
INTERSECT
SELECT
  COUNT(*)
FROM lineitem AS l
WHERE
  EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    WHERE
      ps.ps_partkey = l.l_partkey
      AND ps.ps_suppkey = l.l_suppkey
      AND (
        ps.ps_availqty < 9000 OR ps.ps_supplycost > l.l_tax
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM supplier AS s
    JOIN nation AS n
      ON n.n_nationkey = s.s_nationkey
    WHERE
      s.s_suppkey = l.l_suppkey
      AND (
        n.n_regionkey = 4 OR s.s_acctbal < l.l_extendedprice
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM orders AS o
    JOIN customer AS c
      ON c.c_custkey = o.o_custkey
    WHERE
      o.o_orderkey = l.l_orderkey
      AND (
        c.c_mktsegment = 'BUILDING' OR o.o_totalprice > 1000
      )
  )
INTERSECT
SELECT
  COUNT(*)
FROM lineitem AS l
WHERE
  EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    WHERE
      ps.ps_partkey = l.l_partkey
      AND ps.ps_suppkey = l.l_suppkey
      AND (
        ps.ps_availqty = l.l_quantity OR ps.ps_supplycost <> l.l_tax
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM supplier AS s
    JOIN nation AS n
      ON n.n_nationkey = s.s_nationkey
    WHERE
      s.s_suppkey = l.l_suppkey
      AND (
        n.n_regionkey = 0 OR s.s_acctbal <> l.l_discount
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM orders AS o
    JOIN customer AS c
      ON c.c_custkey = o.o_custkey
    WHERE
      o.o_orderkey = l.l_orderkey
      AND (
        c.c_nationkey >= 0 OR o.o_totalprice <> l.l_extendedprice
      )
  );
