WITH a AS (
  SELECT
    c_custkey,
    c_nationkey,
    c_acctbal
  FROM customer
  WHERE
    c_acctbal > 0
), b AS (
  SELECT
    *
  FROM a
  WHERE
    EXISTS(
      SELECT
        1
      FROM a AS aa
      WHERE
        aa.c_nationkey = a.c_nationkey AND aa.c_acctbal < a.c_acctbal
    )
), c AS (
  SELECT
    *
  FROM b
  WHERE
    EXISTS(
      SELECT
        1
      FROM b AS bb
      WHERE
        bb.c_nationkey = b.c_nationkey AND bb.c_acctbal < b.c_acctbal
    )
), d AS (
  SELECT
    *
  FROM c
  WHERE
    EXISTS(
      SELECT
        1
      FROM c AS cc
      WHERE
        cc.c_nationkey = c.c_nationkey AND cc.c_acctbal < c.c_acctbal
    )
)
SELECT
  COUNT(*)
FROM d;
