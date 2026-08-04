WITH q0 AS (
  SELECT
    l_orderkey,
    l_partkey
  FROM lineitem
  WHERE
    l_shipdate >= TO_DATE('1995-01-01', 'YYYY-MM-DD')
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
), q10 AS (
  SELECT
    *
  FROM q9
  UNION ALL
  SELECT
    *
  FROM q9
), q11 AS (
  SELECT
    *
  FROM q10
  UNION ALL
  SELECT
    *
  FROM q10
), q12 AS (
  SELECT
    *
  FROM q11
  UNION ALL
  SELECT
    *
  FROM q11
), q13 AS (
  SELECT
    *
  FROM q12
  UNION ALL
  SELECT
    *
  FROM q12
), q14 AS (
  SELECT
    *
  FROM q13
  UNION ALL
  SELECT
    *
  FROM q13
), q15 AS (
  SELECT
    *
  FROM q14
  UNION ALL
  SELECT
    *
  FROM q14
), q16 AS (
  SELECT
    *
  FROM q15
  UNION ALL
  SELECT
    *
  FROM q15
), q17 AS (
  SELECT
    *
  FROM q16
  UNION ALL
  SELECT
    *
  FROM q16
), q18 AS (
  SELECT
    *
  FROM q17
  UNION ALL
  SELECT
    *
  FROM q17
), q19 AS (
  SELECT
    *
  FROM q18
  UNION ALL
  SELECT
    *
  FROM q18
), q20 AS (
  SELECT
    *
  FROM q19
  UNION ALL
  SELECT
    *
  FROM q19
), q21 AS (
  SELECT
    *
  FROM q20
  UNION ALL
  SELECT
    *
  FROM q20
), q22 AS (
  SELECT
    *
  FROM q21
  UNION ALL
  SELECT
    *
  FROM q21
)
SELECT
  COUNT(*)
FROM q22;
