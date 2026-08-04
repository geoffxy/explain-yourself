WITH q0 AS (
  SELECT
    c_custkey
  FROM customer
  WHERE
    c_acctbal > 0
), q1 AS (
  SELECT
    *
  FROM q0
  INTERSECT
  SELECT
    *
  FROM q0
), q2 AS (
  SELECT
    *
  FROM q1
  INTERSECT
  SELECT
    *
  FROM q1
), q3 AS (
  SELECT
    *
  FROM q2
  INTERSECT
  SELECT
    *
  FROM q2
), q4 AS (
  SELECT
    *
  FROM q3
  INTERSECT
  SELECT
    *
  FROM q3
), q5 AS (
  SELECT
    *
  FROM q4
  INTERSECT
  SELECT
    *
  FROM q4
)
SELECT
  COUNT(*)
FROM q5;
