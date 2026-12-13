SELECT
  1
FROM (
  SELECT
    l.l_orderkey,
    c.c_nationkey,
    p.p_brand,
    s.s_nationkey
  FROM lineitem AS l
  JOIN orders AS o
    ON o.o_orderkey = l.l_orderkey
  JOIN customer AS c
    ON c.c_custkey = o.o_custkey
  JOIN supplier AS s
    ON s.s_suppkey = l.l_suppkey
  JOIN partsupp AS ps
    ON ps.ps_partkey = l.l_partkey AND ps.ps_suppkey = s.s_suppkey
  JOIN part AS p
    ON p.p_partkey = ps.ps_partkey
) AS q1, (
  SELECT
    l.l_orderkey,
    c.c_nationkey,
    p.p_brand,
    s.s_nationkey
  FROM lineitem AS l
  JOIN orders AS o
    ON o.o_orderkey = l.l_orderkey
  JOIN customer AS c
    ON c.c_custkey = o.o_custkey
  JOIN supplier AS s
    ON s.s_suppkey = l.l_suppkey
  JOIN partsupp AS ps
    ON ps.ps_partkey = l.l_partkey AND ps.ps_suppkey = s.s_suppkey
  JOIN part AS p
    ON p.p_partkey = ps.ps_partkey
) AS q2, (
  SELECT
    l.l_orderkey,
    c.c_nationkey,
    p.p_brand,
    s.s_nationkey
  FROM lineitem AS l
  JOIN orders AS o
    ON o.o_orderkey = l.l_orderkey
  JOIN customer AS c
    ON c.c_custkey = o.o_custkey
  JOIN supplier AS s
    ON s.s_suppkey = l.l_suppkey
  JOIN partsupp AS ps
    ON ps.ps_partkey = l.l_partkey AND ps.ps_suppkey = s.s_suppkey
  JOIN part AS p
    ON p.p_partkey = ps.ps_partkey
) AS q3, (
  SELECT
    l.l_orderkey,
    c.c_nationkey,
    p.p_brand,
    s.s_nationkey
  FROM lineitem AS l
  JOIN orders AS o
    ON o.o_orderkey = l.l_orderkey
  JOIN customer AS c
    ON c.c_custkey = o.o_custkey
  JOIN supplier AS s
    ON s.s_suppkey = l.l_suppkey
  JOIN partsupp AS ps
    ON ps.ps_partkey = l.l_partkey AND ps.ps_suppkey = s.s_suppkey
  JOIN part AS p
    ON p.p_partkey = ps.ps_partkey
) AS q4, (
  SELECT
    l.l_orderkey,
    c.c_nationkey,
    p.p_brand,
    s.s_nationkey
  FROM lineitem AS l
  JOIN orders AS o
    ON o.o_orderkey = l.l_orderkey
  JOIN customer AS c
    ON c.c_custkey = o.o_custkey
  JOIN supplier AS s
    ON s.s_suppkey = l.l_suppkey
  JOIN partsupp AS ps
    ON ps.ps_partkey = l.l_partkey AND ps.ps_suppkey = s.s_suppkey
  JOIN part AS p
    ON p.p_partkey = ps.ps_partkey
) AS q5
WHERE
  q1.c_nationkey = q2.c_nationkey
  AND q2.c_nationkey = q3.c_nationkey
  AND q3.c_nationkey = q4.c_nationkey
  AND q4.c_nationkey = q5.c_nationkey
  AND q1.p_brand = q2.p_brand
  AND q2.p_brand = q3.p_brand
  AND q3.p_brand = q4.p_brand
  AND q4.p_brand = q5.p_brand
  AND q1.s_nationkey = q2.s_nationkey
  AND q2.s_nationkey = q3.s_nationkey
  AND q3.s_nationkey = q4.s_nationkey
  AND q4.s_nationkey = q5.s_nationkey
LIMIT 1;
