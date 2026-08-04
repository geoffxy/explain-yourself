WITH a(k, r) AS (
  SELECT
    n_nationkey,
    n_regionkey
  FROM nation
), b(k, r) AS (
  SELECT
    x.k,
    y.r
  FROM a AS x
  JOIN a AS y
    ON x.r = y.r
), c(k, r) AS (
  SELECT
    x.k,
    y.r
  FROM b AS x
  JOIN b AS y
    ON x.r = y.r
), d(k, r) AS (
  SELECT
    x.k,
    y.r
  FROM c AS x
  JOIN c AS y
    ON x.r = y.r
), e(k, r) AS (
  SELECT
    x.k,
    y.r
  FROM d AS x
  JOIN d AS y
    ON x.r = y.r
), f(k, r) AS (
  SELECT
    x.k,
    y.r
  FROM e AS x
  JOIN e AS y
    ON x.r = y.r
), g(k, r) AS (
  SELECT
    x.k,
    y.r
  FROM f AS x
  JOIN f AS y
    ON x.r = y.r
), h(k, r) AS (
  SELECT
    x.k,
    y.r
  FROM g AS x
  JOIN g AS y
    ON x.r = y.r
)
SELECT
  COUNT(*)
FROM h
WHERE
  k = 1;
