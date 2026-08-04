WITH c1 AS (
  SELECT
    p_partkey
  FROM part
  WHERE
    p_size = 1
), c2 AS (
  SELECT
    *
  FROM c1
  UNION
  SELECT
    *
  FROM c1
), c3 AS (
  SELECT
    *
  FROM c2
  UNION
  SELECT
    *
  FROM c2
), c4 AS (
  SELECT
    *
  FROM c3
  UNION
  SELECT
    *
  FROM c3
), c5 AS (
  SELECT
    *
  FROM c4
  UNION
  SELECT
    *
  FROM c4
), c6 AS (
  SELECT
    *
  FROM c5
  UNION
  SELECT
    *
  FROM c5
), c7 AS (
  SELECT
    *
  FROM c6
  UNION
  SELECT
    *
  FROM c6
), c8 AS (
  SELECT
    *
  FROM c7
  UNION
  SELECT
    *
  FROM c7
), c9 AS (
  SELECT
    *
  FROM c8
  UNION
  SELECT
    *
  FROM c8
), c10 AS (
  SELECT
    *
  FROM c9
  UNION
  SELECT
    *
  FROM c9
), c11 AS (
  SELECT
    *
  FROM c10
  UNION
  SELECT
    *
  FROM c10
), c12 AS (
  SELECT
    *
  FROM c11
  UNION
  SELECT
    *
  FROM c11
), c13 AS (
  SELECT
    *
  FROM c12
  UNION
  SELECT
    *
  FROM c12
), c14 AS (
  SELECT
    *
  FROM c13
  UNION
  SELECT
    *
  FROM c13
), c15 AS (
  SELECT
    *
  FROM c14
  UNION
  SELECT
    *
  FROM c14
), c16 AS (
  SELECT
    *
  FROM c15
  UNION
  SELECT
    *
  FROM c15
), c17 AS (
  SELECT
    *
  FROM c16
  UNION
  SELECT
    *
  FROM c16
), c18 AS (
  SELECT
    *
  FROM c17
  UNION
  SELECT
    *
  FROM c17
)
SELECT
  COUNT(*)
FROM c18;
