SELECT
  s.s_name
FROM supplier AS s
WHERE
  s.s_nationkey IN (
    SELECT
      n_nationkey
    FROM nation
    WHERE
      n_name = 'CANADA'
  )
  AND EXISTS(
    SELECT
      1
    FROM partsupp AS ps
    WHERE
      ps.ps_suppkey = s.s_suppkey
      AND ps.ps_partkey IN (
        SELECT
          p_partkey
        FROM part
        WHERE
          p_name LIKE 'forest%'
      )
      AND ps.ps_availqty > (
        SELECT
          0.5 * SUM(l.l_quantity)
        FROM lineitem AS l
        WHERE
          l.l_partkey = ps.ps_partkey
          AND l.l_suppkey = ps.ps_suppkey
          AND l.l_shipdate >= CAST('1994-01-01' AS DATE)
          AND l.l_shipdate < CAST('1995-01-01' AS DATE)
      )
  )
ORDER BY
  s.s_name;
