SELECT
  COUNT(*)
FROM orders AS o
WHERE
  NOT EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey AND l.l_partkey = o.o_custkey
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey AND l.l_suppkey = o.o_custkey
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey AND l.l_quantity = o.o_shippriority
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey AND l.l_discount < 0.05
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey AND l.l_tax > 0.02
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey AND l.l_extendedprice > o.o_totalprice / 10
  );
