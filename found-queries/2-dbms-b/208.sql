SELECT COUNT(*)
FROM lineitem l1, lineitem l2, lineitem l3, lineitem l4, lineitem l5, lineitem l6, lineitem l7, lineitem l8, lineitem l9, lineitem l10, lineitem l11
WHERE l1.l_partkey = l2.l_partkey AND l1.l_suppkey = l3.l_suppkey AND l1.l_orderkey = l4.l_orderkey
  AND l2.l_suppkey = l3.l_suppkey AND l2.l_orderkey = l5.l_orderkey AND l2.l_partkey = l6.l_partkey
  AND l3.l_orderkey = l4.l_orderkey AND l3.l_partkey = l7.l_partkey AND l3.l_suppkey = l8.l_suppkey
  AND l4.l_partkey = l5.l_partkey AND l4.l_suppkey = l9.l_suppkey
  AND l5.l_orderkey = l6.l_orderkey AND l5.l_partkey = l10.l_partkey
  AND l6.l_suppkey = l7.l_suppkey AND l7.l_orderkey = l8.l_orderkey AND l8.l_partkey = l9.l_partkey AND l9.l_suppkey = l10.l_suppkey
  AND l10.l_orderkey = l11.l_orderkey AND l11.l_suppkey = l2.l_suppkey AND l11.l_partkey = l7.l_partkey
  AND l1.l_shipdate BETWEEN DATE('1994-01-01') AND DATE('1994-12-31')
  AND l11.l_discount BETWEEN 0.02 AND 0.08;
