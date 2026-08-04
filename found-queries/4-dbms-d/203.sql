WITH q0 AS (
  SELECT
    s_suppkey AS k,
    s_nationkey AS v
  FROM supplier
  WHERE
    s_nationkey < 10
), q1 AS (
  SELECT
    a.k AS k,
    b.v AS v
  FROM q0 AS a CROSS APPLY (
    SELECT
      v
    FROM q0 AS b
    WHERE
      b.k = a.k
  ) AS b
), q2 AS (
  SELECT
    a.k AS k,
    b.v AS v
  FROM q1 AS a CROSS APPLY (
    SELECT
      v
    FROM q1 AS b
    WHERE
      b.k = a.k
  ) AS b
), q3 AS (
  SELECT
    a.k AS k,
    b.v AS v
  FROM q2 AS a CROSS APPLY (
    SELECT
      v
    FROM q2 AS b
    WHERE
      b.k = a.k
  ) AS b
), q4 AS (
  SELECT
    a.k AS k,
    b.v AS v
  FROM q3 AS a CROSS APPLY (
    SELECT
      v
    FROM q3 AS b
    WHERE
      b.k = a.k
  ) AS b
), q5 AS (
  SELECT
    a.k AS k,
    b.v AS v
  FROM q4 AS a CROSS APPLY (
    SELECT
      v
    FROM q4 AS b
    WHERE
      b.k = a.k
  ) AS b
), q6 AS (
  SELECT
    a.k AS k,
    b.v AS v
  FROM q5 AS a CROSS APPLY (
    SELECT
      v
    FROM q5 AS b
    WHERE
      b.k = a.k
  ) AS b
), q7 AS (
  SELECT
    a.k AS k,
    b.v AS v
  FROM q6 AS a CROSS APPLY (
    SELECT
      v
    FROM q6 AS b
    WHERE
      b.k = a.k
  ) AS b
), q8 AS (
  SELECT
    a.k AS k,
    b.v AS v
  FROM q7 AS a CROSS APPLY (
    SELECT
      v
    FROM q7 AS b
    WHERE
      b.k = a.k
  ) AS b
)
SELECT
  COUNT(*)
FROM q8;
