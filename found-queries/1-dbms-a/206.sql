WITH q0 AS (
  SELECT
    n_nationkey,
    n_regionkey
  FROM nation
), q1 AS (
  SELECT
    a.n_nationkey,
    b.n_regionkey
  FROM q0 AS a
  JOIN q0 AS b
    ON a.n_regionkey = b.n_regionkey
), q2 AS (
  SELECT
    a.n_nationkey,
    b.n_regionkey
  FROM q1 AS a
  JOIN q1 AS b
    ON a.n_nationkey = b.n_nationkey
), q3 AS (
  SELECT
    a.n_nationkey,
    b.n_regionkey
  FROM q2 AS a
  JOIN q2 AS b
    ON a.n_regionkey = b.n_regionkey
), q4 AS (
  SELECT
    a.n_nationkey,
    b.n_regionkey
  FROM q3 AS a
  JOIN q3 AS b
    ON a.n_nationkey = b.n_nationkey
), q5 AS (
  SELECT
    a.n_nationkey,
    b.n_regionkey
  FROM q4 AS a
  JOIN q4 AS b
    ON a.n_regionkey = b.n_regionkey
), q6 AS (
  SELECT
    a.n_nationkey,
    b.n_regionkey
  FROM q5 AS a
  JOIN q5 AS b
    ON a.n_nationkey = b.n_nationkey
), q7 AS (
  SELECT
    a.n_nationkey,
    b.n_regionkey
  FROM q6 AS a
  JOIN q6 AS b
    ON a.n_regionkey = b.n_regionkey
), q8 AS (
  SELECT
    a.n_nationkey,
    b.n_regionkey
  FROM q7 AS a
  JOIN q7 AS b
    ON a.n_nationkey = b.n_nationkey
), q9 AS (
  SELECT
    a.n_nationkey,
    b.n_regionkey
  FROM q8 AS a
  JOIN q8 AS b
    ON a.n_regionkey = b.n_regionkey
), q10 AS (
  SELECT
    a.n_nationkey,
    b.n_regionkey
  FROM q9 AS a
  JOIN q9 AS b
    ON a.n_nationkey = b.n_nationkey
), q11 AS (
  SELECT
    a.n_nationkey,
    b.n_regionkey
  FROM q10 AS a
  JOIN q10 AS b
    ON a.n_regionkey = b.n_regionkey
)
SELECT
  COUNT(*)
FROM q11;
