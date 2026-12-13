SELECT
  COUNT(*)
FROM orders AS o
JOIN lineitem AS l1
  ON l1.l_orderkey = o.o_orderkey
JOIN lineitem AS l2
  ON l2.l_orderkey = o.o_orderkey AND l2.l_linenumber <> l1.l_linenumber
JOIN lineitem AS l3
  ON l3.l_orderkey = o.o_orderkey AND l3.l_linenumber <> l2.l_linenumber
JOIN lineitem AS l4
  ON l4.l_orderkey = o.o_orderkey AND l4.l_linenumber <> l3.l_linenumber
JOIN lineitem AS l5
  ON l5.l_orderkey = o.o_orderkey AND l5.l_linenumber <> l4.l_linenumber
JOIN lineitem AS l6
  ON l6.l_orderkey = o.o_orderkey AND l6.l_linenumber <> l5.l_linenumber
JOIN lineitem AS l7
  ON l7.l_orderkey = o.o_orderkey AND l7.l_linenumber <> l6.l_linenumber
JOIN lineitem AS l8
  ON l8.l_orderkey = o.o_orderkey AND l8.l_linenumber <> l7.l_linenumber
JOIN lineitem AS l9
  ON l9.l_orderkey = o.o_orderkey AND l9.l_linenumber <> l8.l_linenumber
JOIN lineitem AS l10
  ON l10.l_orderkey = o.o_orderkey AND l10.l_linenumber <> l9.l_linenumber
JOIN lineitem AS l11
  ON l11.l_orderkey = o.o_orderkey AND l11.l_linenumber <> l10.l_linenumber
WHERE
  o.o_orderdate = CAST('1995-01-01' AS DATE);
