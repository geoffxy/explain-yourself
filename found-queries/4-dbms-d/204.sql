WITH q0 AS (
  SELECT
    l_orderkey AS l_orderkey,
    l_partkey AS l_partkey,
    l_suppkey AS l_suppkey
  FROM lineitem
  WHERE
    l_shipdate < '1995-01-01'
), q1 AS (
  SELECT
    a.l_orderkey AS l_orderkey,
    a.l_partkey AS l_partkey,
    b.l_suppkey AS l_suppkey
  FROM q0 AS a
  JOIN q0 AS b
    ON a.l_orderkey = b.l_orderkey AND a.l_partkey = b.l_partkey
), q2 AS (
  SELECT
    a.l_orderkey AS l_orderkey,
    b.l_partkey AS l_partkey,
    a.l_suppkey AS l_suppkey
  FROM q1 AS a
  JOIN q1 AS b
    ON a.l_orderkey = b.l_orderkey AND a.l_suppkey = b.l_suppkey
), q3 AS (
  SELECT
    a.l_orderkey AS l_orderkey,
    a.l_partkey AS l_partkey,
    b.l_suppkey AS l_suppkey
  FROM q2 AS a
  JOIN q2 AS b
    ON a.l_orderkey = b.l_orderkey AND a.l_partkey = b.l_partkey
), q4 AS (
  SELECT
    a.l_orderkey AS l_orderkey,
    a.l_partkey AS l_partkey,
    b.l_suppkey AS l_suppkey
  FROM q3 AS a
  JOIN q3 AS b
    ON a.l_orderkey = b.l_orderkey AND a.l_suppkey = b.l_suppkey
), q5 AS (
  SELECT
    a.l_orderkey AS l_orderkey,
    a.l_partkey AS l_partkey,
    b.l_suppkey AS l_suppkey
  FROM q4 AS a
  JOIN q4 AS b
    ON a.l_orderkey = b.l_orderkey AND a.l_partkey = b.l_partkey
), q6 AS (
  SELECT
    a.l_orderkey AS l_orderkey
  FROM q5 AS a
  JOIN q5 AS b
    ON a.l_orderkey = b.l_orderkey AND a.l_suppkey = b.l_suppkey
)
SELECT
  COUNT(*)
FROM q6;
