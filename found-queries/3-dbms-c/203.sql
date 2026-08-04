SELECT
  COUNT(*)
FROM supplier s1
JOIN supplier s2
  ON s1.s_nationkey = s2.s_nationkey
JOIN supplier s3
  ON s1.s_nationkey = s3.s_nationkey OR s2.s_suppkey = s3.s_suppkey
JOIN supplier s4
  ON s2.s_nationkey = s4.s_nationkey OR s3.s_suppkey = s4.s_suppkey
JOIN supplier s5
  ON s3.s_nationkey = s5.s_nationkey OR s4.s_suppkey = s5.s_suppkey
JOIN supplier s6
  ON s4.s_nationkey = s6.s_nationkey OR s5.s_suppkey = s6.s_suppkey
JOIN supplier s7
  ON s5.s_nationkey = s7.s_nationkey OR s6.s_suppkey = s7.s_suppkey
JOIN supplier s8
  ON s6.s_nationkey = s8.s_suppkey OR s7.s_suppkey = s8.s_suppkey
JOIN supplier s9
  ON s7.s_nationkey = s9.s_nationkey OR s8.s_suppkey = s9.s_suppkey
JOIN nation n
  ON n.n_nationkey = s1.s_nationkey
WHERE
  n.n_regionkey = s9.s_nationkey;
