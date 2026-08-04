WITH a AS (
  SELECT
    p_partkey AS k
  FROM part
  WHERE
    p_size = 1
), b AS (
  SELECT
    p_partkey AS k
  FROM part
  WHERE
    p_size = 2
), c AS (
  SELECT
    p_partkey AS k
  FROM part
  WHERE
    p_size = 3
), d AS (
  SELECT
    p_partkey AS k
  FROM part
  WHERE
    p_size = 4
), e AS (
  SELECT
    p_partkey AS k
  FROM part
  WHERE
    p_size = 5
), f AS (
  SELECT
    p_partkey AS k
  FROM part
  WHERE
    p_size = 6
), g AS (
  SELECT
    p_partkey AS k
  FROM part
  WHERE
    p_size = 7
), h AS (
  SELECT
    p_partkey AS k
  FROM part
  WHERE
    p_size = 8
), i AS (
  SELECT
    p_partkey AS k
  FROM part
  WHERE
    p_size = 9
), j AS (
  SELECT
    p_partkey AS k
  FROM part
  WHERE
    p_size = 10
), m AS (
  SELECT
    p_partkey AS k
  FROM part
  WHERE
    p_size = 11
), n AS (
  SELECT
    p_partkey AS k
  FROM part
  WHERE
    p_size = 12
)
SELECT
  COUNT(*)
FROM a, b, c, d, e, f, g, h, i, j, m, n
WHERE
  a.k < b.k
  AND b.k < c.k
  AND c.k < d.k
  AND d.k < e.k
  AND e.k < f.k
  AND f.k < g.k
  AND g.k < h.k
  AND h.k < i.k
  AND i.k < j.k
  AND j.k < m.k
  AND m.k < n.k;
