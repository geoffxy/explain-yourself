SELECT
  COUNT(*)
FROM lineitem AS l
WHERE
  l.l_partkey = ANY (
    SELECT
      ps_partkey
    FROM partsupp AS ps
    WHERE
      ps.ps_suppkey = l.l_suppkey AND ps.ps_availqty > l.l_quantity
  )
  AND l.l_orderkey = ANY (
    SELECT
      o_orderkey
    FROM orders AS o
    WHERE
      o.o_custkey IN (
        SELECT
          c_custkey
        FROM customer
        WHERE
          c_nationkey = (
            l.l_suppkey % 25
          )
      )
  );
