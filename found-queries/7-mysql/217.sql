SELECT COUNT(*)
FROM supplier s1
JOIN supplier s2
JOIN supplier s3
JOIN supplier s4
JOIN nation n1 ON n1.n_nationkey = s1.s_nationkey
JOIN nation n2 ON n2.n_nationkey = s2.s_nationkey
JOIN region r1 ON r1.r_regionkey = n1.n_regionkey
WHERE (
  (s1.s_suppkey = s2.s_suppkey AND s2.s_suppkey = s3.s_suppkey)
  OR (s1.s_suppkey = s3.s_suppkey AND s2.s_suppkey = s4.s_suppkey)
  OR (s1.s_suppkey = s4.s_suppkey AND s2.s_suppkey = s3.s_suppkey)
  OR (s1.s_suppkey = s2.s_suppkey AND s3.s_suppkey = s4.s_suppkey)
)
AND EXISTS (
  SELECT 1
  FROM customer c
  JOIN orders o ON o.o_custkey = c.c_custkey
  WHERE (
    c.c_nationkey IN (n1.n_nationkey, n2.n_nationkey)
    OR o.o_orderkey % 13 = s1.s_suppkey % 13
    OR o.o_custkey % 17 = s2.s_suppkey % 17
  )
  AND EXISTS (
    SELECT 1
    FROM lineitem l1
    JOIN lineitem l2 ON l1.l_orderkey = l2.l_orderkey
    JOIN partsupp ps ON ps.ps_partkey = l1.l_partkey AND ps.ps_suppkey = l2.l_suppkey
    WHERE (
      l1.l_suppkey IN (s1.s_suppkey, s3.s_suppkey)
      OR l2.l_suppkey IN (s2.s_suppkey, s4.s_suppkey)
      OR ps.ps_suppkey IN (s1.s_suppkey, s2.s_suppkey, s3.s_suppkey, s4.s_suppkey)
    )
    AND (
      l1.l_shipdate < o.o_orderdate
      OR l2.l_commitdate < l1.l_receiptdate
      OR ps.ps_availqty > 100
    )
  )
)
AND (
  r1.r_name <> 'AFRICA' OR s4.s_acctbal > 1000 OR s3.s_acctbal < s2.s_acctbal
)
AND s1.s_acctbal > 0 AND s2.s_acctbal > 0 AND s3.s_acctbal > 0 AND s4.s_acctbal > 0;
