WITH q0 AS (
  SELECT
    l_orderkey,
    l_partkey
  FROM lineitem
  WHERE
    l_shipdate < DATE('1995-01-01')
), q1 AS (
  SELECT
    *
  FROM q0 AS a
  WHERE
    EXISTS(
      SELECT
        1
      FROM q0 AS b
      WHERE
        b.l_orderkey = a.l_orderkey AND b.l_partkey <> a.l_partkey
    )
), q2 AS (
  SELECT
    *
  FROM q1 AS a
  WHERE
    EXISTS(
      SELECT
        1
      FROM q1 AS b
      WHERE
        b.l_orderkey = a.l_orderkey AND b.l_partkey <> a.l_partkey
    )
), q3 AS (
  SELECT
    *
  FROM q2 AS a
  WHERE
    EXISTS(
      SELECT
        1
      FROM q2 AS b
      WHERE
        b.l_orderkey = a.l_orderkey AND b.l_partkey <> a.l_partkey
    )
), q4 AS (
  SELECT
    *
  FROM q3 AS a
  WHERE
    EXISTS(
      SELECT
        1
      FROM q3 AS b
      WHERE
        b.l_orderkey = a.l_orderkey AND b.l_partkey <> a.l_partkey
    )
), q5 AS (
  SELECT
    *
  FROM q4 AS a
  WHERE
    EXISTS(
      SELECT
        1
      FROM q4 AS b
      WHERE
        b.l_orderkey = a.l_orderkey AND b.l_partkey <> a.l_partkey
    )
), q6 AS (
  SELECT
    *
  FROM q5 AS a
  WHERE
    EXISTS(
      SELECT
        1
      FROM q5 AS b
      WHERE
        b.l_orderkey = a.l_orderkey AND b.l_partkey <> a.l_partkey
    )
), q7 AS (
  SELECT
    *
  FROM q6 AS a
  WHERE
    EXISTS(
      SELECT
        1
      FROM q6 AS b
      WHERE
        b.l_orderkey = a.l_orderkey AND b.l_partkey <> a.l_partkey
    )
)
SELECT
  COUNT(*)
FROM q7;
