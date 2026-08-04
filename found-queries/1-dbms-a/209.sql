SELECT
  COUNT(*)
FROM customer AS c
WHERE
  c.c_custkey IN (
    SELECT
      o.o_custkey
    FROM orders AS o
    WHERE
      o.o_orderkey IN (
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
  AND c.c_acctbal > 0;
