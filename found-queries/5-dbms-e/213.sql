SELECT
  COUNT(*)
FROM lineitem AS l
WHERE
  (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l2.l_orderkey,
      l2.l_partkey,
      l2.l_suppkey
    FROM lineitem AS l2
    GROUP BY
      l2.l_orderkey,
      l2.l_partkey,
      l2.l_suppkey
    HAVING
      SUM(l2.l_quantity) > l.l_quantity
  )
  AND (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l3.l_orderkey,
      l3.l_partkey,
      l3.l_suppkey
    FROM lineitem AS l3
    GROUP BY
      l3.l_orderkey,
      l3.l_partkey,
      l3.l_suppkey
    HAVING
      SUM(l3.l_extendedprice) > l.l_extendedprice
  )
  AND (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l4.l_orderkey,
      l4.l_partkey,
      l4.l_suppkey
    FROM lineitem AS l4
    GROUP BY
      l4.l_orderkey,
      l4.l_partkey,
      l4.l_suppkey
    HAVING
      AVG(l4.l_discount) < l.l_discount
  )
  AND (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l5.l_orderkey,
      l5.l_partkey,
      l5.l_suppkey
    FROM lineitem AS l5
    GROUP BY
      l5.l_orderkey,
      l5.l_partkey,
      l5.l_suppkey
    HAVING
      AVG(l5.l_tax) < l.l_tax
  );
