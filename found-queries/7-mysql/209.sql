SELECT
  COUNT(*)
FROM orders AS o
JOIN lineitem AS l1
  ON l1.l_orderkey = o.o_orderkey
JOIN lineitem AS l2
  ON l2.l_orderkey = o.o_orderkey
JOIN lineitem AS l3
  ON l3.l_orderkey = o.o_orderkey
JOIN lineitem AS l4
  ON l4.l_orderkey = o.o_orderkey
JOIN lineitem AS l5
  ON l5.l_orderkey = o.o_orderkey
JOIN lineitem AS l6
  ON l6.l_orderkey = o.o_orderkey
JOIN lineitem AS l7
  ON l7.l_orderkey = o.o_orderkey
JOIN lineitem AS l8
  ON l8.l_orderkey = o.o_orderkey
JOIN lineitem AS l9
  ON l9.l_orderkey = o.o_orderkey
JOIN lineitem AS l10
  ON l10.l_orderkey = o.o_orderkey
JOIN lineitem AS l11
  ON l11.l_orderkey = o.o_orderkey
WHERE
  o.o_orderkey < 10;
