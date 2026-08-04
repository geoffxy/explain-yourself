WITH a AS (
  SELECT
    p_partkey AS k,
    p_brand AS b,
    p_size AS s
  FROM part
  WHERE
    p_type LIKE 'PROMO%'
), b AS (
  SELECT
    *
  FROM a
  EXCEPT
  SELECT
    x.*
  FROM a AS x
  JOIN a AS y
    ON x.b = y.b AND x.s <> y.s
), c AS (
  SELECT
    *
  FROM b
  EXCEPT
  SELECT
    x.*
  FROM b AS x
  JOIN b AS y
    ON x.k = y.k
), d AS (
  SELECT
    *
  FROM c
  EXCEPT
  SELECT
    x.*
  FROM c AS x
  JOIN c AS y
    ON x.b = y.b
)
SELECT
  COUNT(*)
FROM d;
