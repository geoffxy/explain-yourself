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
    WHERE
      l2.l_quantity > l.l_quantity
  )
  AND (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l3.l_orderkey,
      l3.l_partkey,
      l3.l_suppkey
    FROM lineitem AS l3
    WHERE
      l3.l_extendedprice > l.l_extendedprice
  )
  AND (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l4.l_orderkey,
      l4.l_partkey,
      l4.l_suppkey
    FROM lineitem AS l4
    WHERE
      l4.l_shipdate < l.l_receiptdate
  )
  AND (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l5.l_orderkey,
      l5.l_partkey,
      l5.l_suppkey
    FROM lineitem AS l5
    WHERE
      l5.l_commitdate < l.l_receiptdate
  )
  AND (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l6.l_orderkey,
      l6.l_partkey,
      l6.l_suppkey
    FROM lineitem AS l6
    WHERE
      l6.l_discount < l.l_discount
  )
  AND (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l7.l_orderkey,
      l7.l_partkey,
      l7.l_suppkey
    FROM lineitem AS l7
    WHERE
      l7.l_tax < l.l_tax
  )
  AND (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l8.l_orderkey,
      l8.l_partkey,
      l8.l_suppkey
    FROM lineitem AS l8
    WHERE
      l8.l_linenumber <= l.l_linenumber
  )
  AND (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l9.l_orderkey,
      l9.l_partkey,
      l9.l_suppkey
    FROM lineitem AS l9
    WHERE
      l9.l_receiptdate >= l.l_shipdate
  )
  AND (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l10.l_orderkey,
      l10.l_partkey,
      l10.l_suppkey
    FROM lineitem AS l10
    WHERE
      l10.l_partkey >= l.l_partkey
  )
  AND (l.l_orderkey, l.l_partkey, l.l_suppkey) IN (
    SELECT
      l11.l_orderkey,
      l11.l_partkey,
      l11.l_suppkey
    FROM lineitem AS l11
    WHERE
      l11.l_suppkey >= l.l_suppkey
  );
