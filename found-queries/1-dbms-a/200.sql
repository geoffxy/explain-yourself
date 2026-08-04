SELECT
  COUNT(*)
FROM lineitem AS l1
WHERE
  l1.l_receiptdate > l1.l_commitdate
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l2
    WHERE
      l2.l_orderkey = l1.l_orderkey AND l2.l_suppkey <> l1.l_suppkey
  )
  AND NOT EXISTS(
    SELECT
      1
    FROM lineitem AS l3
    WHERE
      l3.l_orderkey = l1.l_orderkey
      AND l3.l_suppkey <> l1.l_suppkey
      AND l3.l_receiptdate > l3.l_commitdate
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l4
    WHERE
      l4.l_orderkey = l1.l_orderkey AND l4.l_partkey = l1.l_partkey
  );
