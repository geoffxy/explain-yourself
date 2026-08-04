SELECT COUNT(*)
FROM nation n1
JOIN nation n2
JOIN nation n3
JOIN nation n4
JOIN nation n5
JOIN nation n6
JOIN nation n7
JOIN nation n8
JOIN supplier s
JOIN customer c
WHERE n1.n_regionkey = n2.n_regionkey
  AND n2.n_regionkey = n3.n_regionkey
  AND n3.n_regionkey = n4.n_regionkey
  AND n4.n_regionkey = n5.n_regionkey
  AND n5.n_regionkey = n6.n_regionkey
  AND n6.n_regionkey = n7.n_regionkey
  AND n7.n_regionkey = n8.n_regionkey
  AND s.s_nationkey IN (n1.n_nationkey, n3.n_nationkey, n5.n_nationkey, n7.n_nationkey)
  AND c.c_nationkey IN (n2.n_nationkey, n4.n_nationkey, n6.n_nationkey, n8.n_nationkey)
  AND EXISTS (
    SELECT 1
    FROM orders o
    JOIN lineitem l ON l.l_orderkey = o.o_orderkey
    WHERE o.o_custkey = c.c_custkey
      AND EXISTS (
        SELECT 1
        FROM partsupp ps
        WHERE ps.ps_suppkey = s.s_suppkey
          AND ps.ps_partkey = l.l_partkey
          AND ps.ps_availqty > (
            SELECT AVG(ps2.ps_availqty)
            FROM partsupp ps2
            WHERE ps2.ps_partkey = ps.ps_partkey
          )
      )
  );
