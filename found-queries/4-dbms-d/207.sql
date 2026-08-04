WITH base AS (
  SELECT
    c.c_custkey,
    o.o_orderkey,
    l.l_partkey,
    l.l_suppkey,
    l.l_shipdate,
    o.o_orderdate
  FROM
    customer c
    JOIN orders o ON o.o_custkey = c.c_custkey
    JOIN lineitem l ON l.l_orderkey = o.o_orderkey
),
r1 AS (SELECT * FROM base WHERE DATEDIFF(day, o_orderdate, l_shipdate) BETWEEN 0 AND 10),
r2 AS (SELECT * FROM base WHERE DATEDIFF(day, o_orderdate, l_shipdate) BETWEEN 11 AND 20),
r3 AS (SELECT * FROM base WHERE DATEDIFF(day, o_orderdate, l_shipdate) BETWEEN 21 AND 30),
r4 AS (SELECT * FROM base WHERE DATEDIFF(day, o_orderdate, l_shipdate) BETWEEN 31 AND 40),
r5 AS (SELECT * FROM base WHERE DATEDIFF(day, o_orderdate, l_shipdate) BETWEEN 41 AND 50),
r6 AS (SELECT * FROM base WHERE DATEDIFF(day, o_orderdate, l_shipdate) BETWEEN 51 AND 60),
r7 AS (SELECT * FROM base WHERE DATEDIFF(day, o_orderdate, l_shipdate) BETWEEN 61 AND 70),
r8 AS (SELECT * FROM base WHERE DATEDIFF(day, o_orderdate, l_shipdate) BETWEEN 71 AND 80)
SELECT
  COUNT_BIG(*)
FROM
  r1
  FULL OUTER JOIN r2 ON r2.c_custkey = r1.c_custkey
  AND r2.o_orderkey = r1.o_orderkey
  AND r2.l_partkey = r1.l_partkey
  AND r2.l_suppkey = r1.l_suppkey
  FULL OUTER JOIN r3 ON r3.c_custkey = COALESCE(r1.c_custkey, r2.c_custkey)
  AND r3.o_orderkey = COALESCE(r1.o_orderkey, r2.o_orderkey)
  AND r3.l_partkey = COALESCE(r1.l_partkey, r2.l_partkey)
  AND r3.l_suppkey = COALESCE(r1.l_suppkey, r2.l_suppkey)
  FULL OUTER JOIN r4 ON r4.c_custkey = COALESCE(r1.c_custkey, r2.c_custkey, r3.c_custkey)
  AND r4.o_orderkey = COALESCE(r1.o_orderkey, r2.o_orderkey, r3.o_orderkey)
  AND r4.l_partkey = COALESCE(r1.l_partkey, r2.l_partkey, r3.l_partkey)
  AND r4.l_suppkey = COALESCE(r1.l_suppkey, r2.l_suppkey, r3.l_suppkey)
  FULL OUTER JOIN r5 ON r5.c_custkey = COALESCE(r1.c_custkey, r2.c_custkey, r3.c_custkey, r4.c_custkey)
  AND r5.o_orderkey = COALESCE(r1.o_orderkey, r2.o_orderkey, r3.o_orderkey, r4.o_orderkey)
  AND r5.l_partkey = COALESCE(r1.l_partkey, r2.l_partkey, r3.l_partkey, r4.l_partkey)
  AND r5.l_suppkey = COALESCE(r1.l_suppkey, r2.l_suppkey, r3.l_suppkey, r4.l_suppkey)
  FULL OUTER JOIN r6 ON r6.c_custkey = COALESCE(r1.c_custkey, r2.c_custkey, r3.c_custkey, r4.c_custkey, r5.c_custkey)
  AND r6.o_orderkey = COALESCE(r1.o_orderkey, r2.o_orderkey, r3.o_orderkey, r4.o_orderkey, r5.o_orderkey)
  AND r6.l_partkey = COALESCE(r1.l_partkey, r2.l_partkey, r3.l_partkey, r4.l_partkey, r5.l_partkey)
  AND r6.l_suppkey = COALESCE(r1.l_suppkey, r2.l_suppkey, r3.l_suppkey, r4.l_suppkey, r5.l_suppkey)
  FULL OUTER JOIN r7 ON r7.c_custkey = COALESCE(r1.c_custkey, r2.c_custkey, r3.c_custkey, r4.c_custkey, r5.c_custkey, r6.c_custkey)
  AND r7.o_orderkey = COALESCE(r1.o_orderkey, r2.o_orderkey, r3.o_orderkey, r4.o_orderkey, r5.o_orderkey, r6.o_orderkey)
  AND r7.l_partkey = COALESCE(r1.l_partkey, r2.l_partkey, r3.l_partkey, r4.l_partkey, r5.l_partkey, r6.l_partkey)
  AND r7.l_suppkey = COALESCE(r1.l_suppkey, r2.l_suppkey, r3.l_suppkey, r4.l_suppkey, r5.l_suppkey, r6.l_suppkey)
  FULL OUTER JOIN r8 ON r8.c_custkey = COALESCE(r1.c_custkey, r2.c_custkey, r3.c_custkey, r4.c_custkey, r5.c_custkey, r6.c_custkey, r7.c_custkey)
  AND r8.o_orderkey = COALESCE(r1.o_orderkey, r2.o_orderkey, r3.o_orderkey, r4.o_orderkey, r5.o_orderkey, r6.o_orderkey, r7.o_orderkey)
  AND r8.l_partkey = COALESCE(r1.l_partkey, r2.l_partkey, r3.l_partkey, r4.l_partkey, r5.l_partkey, r6.l_partkey, r7.l_partkey)
  AND r8.l_suppkey = COALESCE(r1.l_suppkey, r2.l_suppkey, r3.l_suppkey, r4.l_suppkey, r5.l_suppkey, r6.l_suppkey, r7.l_suppkey);

