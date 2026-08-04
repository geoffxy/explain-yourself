SELECT
  COUNT(*)
FROM customer AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM orders AS o1, orders AS o2, orders AS o3, orders AS o4, orders AS o5, orders AS o6, lineitem AS l1, lineitem AS l2, lineitem AS l3, lineitem AS l4, lineitem AS l5, lineitem AS l6
    WHERE
      o1.o_custkey = c.c_custkey
      AND o2.o_custkey = c.c_custkey
      AND o3.o_custkey = c.c_custkey
      AND o4.o_custkey = c.c_custkey
      AND o5.o_custkey = c.c_custkey
      AND o6.o_custkey = c.c_custkey
      AND l1.l_orderkey = o1.o_orderkey
      AND l2.l_orderkey = o2.o_orderkey
      AND l3.l_orderkey = o3.o_orderkey
      AND l4.l_orderkey = o4.o_orderkey
      AND l5.l_orderkey = o5.o_orderkey
      AND l6.l_orderkey = o6.o_orderkey
      AND (
        l1.l_partkey = l2.l_partkey OR l1.l_suppkey = l2.l_suppkey
      )
      AND (
        l2.l_partkey = l3.l_partkey OR l2.l_suppkey = l3.l_suppkey
      )
      AND (
        l3.l_partkey = l4.l_partkey OR l3.l_suppkey = l4.l_suppkey
      )
      AND (
        l4.l_partkey = l5.l_partkey OR l4.l_suppkey = l5.l_suppkey
      )
      AND (
        l5.l_partkey = l6.l_partkey OR l5.l_suppkey = l6.l_suppkey
      )
  );
