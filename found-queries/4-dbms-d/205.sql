WITH y AS (
  SELECT
    ps.ps_partkey AS p,
    ps.ps_suppkey AS s,
    su.s_nationkey AS n,
    ps.ps_availqty AS q
  FROM partsupp AS ps
  JOIN supplier AS su
    ON su.s_suppkey = ps.ps_suppkey
  WHERE
    ps.ps_supplycost >= 0
), y1 AS (
  SELECT
    p,
    s,
    n,
    q
  FROM y
  UNION ALL
  SELECT
    p,
    s,
    n,
    q
  FROM y
  WHERE
    p > 0
), y2 AS (
  SELECT
    p,
    s,
    n,
    q
  FROM y1
  UNION ALL
  SELECT
    p,
    s,
    n,
    q
  FROM y1
  WHERE
    s > 0
), y3 AS (
  SELECT
    p,
    s,
    n,
    q
  FROM y2
  UNION ALL
  SELECT
    p,
    s,
    n,
    q
  FROM y2
  WHERE
    n >= 0
), y4 AS (
  SELECT
    p,
    s,
    n,
    q
  FROM y3
  UNION ALL
  SELECT
    p,
    s,
    n,
    q
  FROM y3
  WHERE
    q >= 0
), y5 AS (
  SELECT
    p,
    s,
    n,
    q
  FROM y4
  UNION ALL
  SELECT
    p,
    s,
    n,
    q
  FROM y4
  WHERE
    p <> s
), y6 AS (
  SELECT
    p,
    s,
    n,
    q
  FROM y5
  UNION ALL
  SELECT
    p,
    s,
    n,
    q
  FROM y5
  WHERE
    n < 25
), y7 AS (
  SELECT
    p,
    s,
    n,
    q
  FROM y6
  UNION ALL
  SELECT
    p,
    s,
    n,
    q
  FROM y6
  WHERE
    NOT q IS NULL
), y8 AS (
  SELECT
    p,
    s,
    n,
    q
  FROM y7
  UNION ALL
  SELECT
    p,
    s,
    n,
    q
  FROM y7
  WHERE
    p <> n
)
SELECT
  COUNT_BIG(*)
FROM y8 AS a
JOIN y8 AS b
  ON b.p = a.p AND b.n = a.n
JOIN y8 AS c
  ON c.s = b.s AND c.p = a.p
JOIN y8 AS d
  ON d.p = c.p AND d.s = a.s AND d.n = b.n
WHERE
  a.q <= b.q OR b.q <= c.q OR c.q <= d.q OR d.q <= a.q;
