WITH q1 AS (
  SELECT
    n_nationkey AS k,
    n_regionkey AS r
  FROM nation
), q2 AS (
  SELECT
    a.k,
    a.r
  FROM q1 AS a
  WHERE
    EXISTS(
      SELECT
        1
      FROM q1 AS b
      WHERE
        b.r = a.r
    )
    OR a.k IN (
      SELECT
        k
      FROM q1
    )
), q3 AS (
  SELECT
    a.k,
    a.r
  FROM q2 AS a
  WHERE
    EXISTS(
      SELECT
        1
      FROM q2 AS b
      WHERE
        b.r = a.r
    )
    OR a.k IN (
      SELECT
        k
      FROM q2
    )
), q4 AS (
  SELECT
    a.k,
    a.r
  FROM q3 AS a
  WHERE
    EXISTS(
      SELECT
        1
      FROM q3 AS b
      WHERE
        b.r = a.r
    )
    OR a.k IN (
      SELECT
        k
      FROM q3
    )
), q5 AS (
  SELECT
    a.k,
    a.r
  FROM q4 AS a
  WHERE
    EXISTS(
      SELECT
        1
      FROM q4 AS b
      WHERE
        b.r = a.r
    )
    OR a.k IN (
      SELECT
        k
      FROM q4
    )
), q6 AS (
  SELECT
    a.k,
    a.r
  FROM q5 AS a
  WHERE
    EXISTS(
      SELECT
        1
      FROM q5 AS b
      WHERE
        b.r = a.r
    )
    OR a.k IN (
      SELECT
        k
      FROM q5
    )
)
SELECT
  COUNT(*)
FROM q6;
