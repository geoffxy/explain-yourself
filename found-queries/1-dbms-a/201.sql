WITH q0 AS (
  SELECT
    p_partkey
  FROM part
  WHERE
    p_size = 1
), q1 AS (
  SELECT
    *
  FROM q0
  UNION ALL
  SELECT
    *
  FROM q0
), q2 AS (
  SELECT
    *
  FROM q1
  UNION ALL
  SELECT
    *
  FROM q1
), q3 AS (
  SELECT
    *
  FROM q2
  UNION ALL
  SELECT
    *
  FROM q2
), q4 AS (
  SELECT
    *
  FROM q3
  UNION ALL
  SELECT
    *
  FROM q3
), q5 AS (
  SELECT
    *
  FROM q4
  UNION ALL
  SELECT
    *
  FROM q4
), q6 AS (
  SELECT
    *
  FROM q5
  UNION ALL
  SELECT
    *
  FROM q5
), q7 AS (
  SELECT
    *
  FROM q6
  UNION ALL
  SELECT
    *
  FROM q6
), q8 AS (
  SELECT
    *
  FROM q7
  UNION ALL
  SELECT
    *
  FROM q7
), q9 AS (
  SELECT
    *
  FROM q8
  UNION ALL
  SELECT
    *
  FROM q8
)
SELECT
  COUNT(*)
FROM q9;
