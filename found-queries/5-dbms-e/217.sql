SELECT
  c.c_custkey
FROM customer AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey
      AND o.o_orderkey IN (
        SELECT
          l.l_orderkey
        FROM lineitem AS l
        WHERE
          l.l_partkey IN (
            SELECT
              ps.ps_partkey
            FROM partsupp AS ps
            WHERE
              ps.ps_suppkey IN (
                SELECT
                  s.s_suppkey
                FROM supplier AS s
                WHERE
                  s.s_nationkey = c.c_nationkey
              )
          )
      )
  )
  OR EXISTS(
    SELECT
      1
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey
      AND o.o_orderkey IN (
        SELECT
          l.l_orderkey
        FROM lineitem AS l
        WHERE
          l.l_suppkey IN (
            SELECT
              ps.ps_suppkey
            FROM partsupp AS ps
            WHERE
              ps.ps_partkey IN (
                SELECT
                  p.p_partkey
                FROM part AS p
                WHERE
                  p.p_size = c.c_nationkey + 1
              )
          )
      )
  )
  OR EXISTS(
    SELECT
      1
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey
      AND o.o_orderkey IN (
        SELECT
          l.l_orderkey
        FROM lineitem AS l
        WHERE
          l.l_partkey IN (
            SELECT
              p.p_partkey
            FROM part AS p
            WHERE
              p.p_brand = c.c_mktsegment
          )
      )
  )
  OR EXISTS(
    SELECT
      1
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey
      AND o.o_orderkey IN (
        SELECT
          l.l_orderkey
        FROM lineitem AS l
        WHERE
          l.l_suppkey IN (
            SELECT
              s.s_suppkey
            FROM supplier AS s
            WHERE
              s.s_nationkey = c.c_nationkey
          )
      )
  )
  OR EXISTS(
    SELECT
      1
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey
      AND o.o_orderkey IN (
        SELECT
          l.l_orderkey
        FROM lineitem AS l
        WHERE
          l.l_partkey IN (
            SELECT
              ps.ps_partkey
            FROM partsupp AS ps
            WHERE
              ps.ps_supplycost < c.c_acctbal
          )
      )
  )
  OR EXISTS(
    SELECT
      1
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey
      AND o.o_orderkey IN (
        SELECT
          l.l_orderkey
        FROM lineitem AS l
        WHERE
          l.l_suppkey IN (
            SELECT
              ps.ps_suppkey
            FROM partsupp AS ps
            WHERE
              ps.ps_availqty > c.c_nationkey
          )
      )
  )
  OR EXISTS(
    SELECT
      1
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey
      AND o.o_orderkey IN (
        SELECT
          l.l_orderkey
        FROM lineitem AS l
        WHERE
          l.l_partkey IN (
            SELECT
              ps.ps_partkey
            FROM partsupp AS ps
            WHERE
              ps.ps_suppkey IN (
                SELECT
                  s.s_suppkey
                FROM supplier AS s
                WHERE
                  s.s_acctbal > c.c_acctbal
              )
          )
      )
  )
  OR EXISTS(
    SELECT
      1
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey
      AND o.o_orderkey IN (
        SELECT
          l.l_orderkey
        FROM lineitem AS l
        WHERE
          l.l_suppkey IN (
            SELECT
              ps.ps_suppkey
            FROM partsupp AS ps
            WHERE
              ps.ps_partkey IN (
                SELECT
                  p.p_partkey
                FROM part AS p
                WHERE
                  p.p_retailprice > c.c_acctbal
              )
          )
      )
  )
LIMIT 1;
