WITH c0 AS (
  SELECT
    n_nationkey AS k,
    n_regionkey AS r
  FROM nation
), c1 AS (
  SELECT
    a.k AS k,
    b.r AS r
  FROM c0 AS a
  JOIN c0 AS b
    ON a.r = b.r OR a.k = b.k
), c2 AS (
  SELECT
    a.k AS k,
    b.r AS r
  FROM c1 AS a
  JOIN c1 AS b
    ON a.r = b.r OR a.k = b.k
), c3 AS (
  SELECT
    a.k AS k,
    b.r AS r
  FROM c2 AS a
  JOIN c2 AS b
    ON a.r = b.r OR a.k = b.k
), c4 AS (
  SELECT
    a.k AS k,
    b.r AS r
  FROM c3 AS a
  JOIN c3 AS b
    ON a.r = b.r OR a.k = b.k
), c5 AS (
  SELECT
    a.k AS k,
    b.r AS r
  FROM c4 AS a
  JOIN c4 AS b
    ON a.r = b.r OR a.k = b.k
), c6 AS (
  SELECT
    a.k AS k,
    b.r AS r
  FROM c5 AS a
  JOIN c5 AS b
    ON a.r = b.r OR a.k = b.k
), c7 AS (
  SELECT
    a.k AS k,
    b.r AS r
  FROM c6 AS a
  JOIN c6 AS b
    ON a.r = b.r OR a.k = b.k
), c8 AS (
  SELECT
    a.k AS k,
    b.r AS r
  FROM c7 AS a
  JOIN c7 AS b
    ON a.r = b.r OR a.k = b.k
), c9 AS (
  SELECT
    a.k AS k,
    b.r AS r
  FROM c8 AS a
  JOIN c8 AS b
    ON a.r = b.r OR a.k = b.k
), c10 AS (
  SELECT
    a.k AS k,
    b.r AS r
  FROM c9 AS a
  JOIN c9 AS b
    ON a.r = b.r OR a.k = b.k
)
SELECT
TOP 1
  *
FROM c10
WHERE
  k <> r;
