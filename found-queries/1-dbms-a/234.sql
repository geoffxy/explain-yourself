WITH t AS (
  SELECT
    o_orderkey AS k,
    o_custkey AS a
  FROM orders
  UNION ALL
  SELECT
    c_custkey,
    c_nationkey
  FROM customer
), r AS (
  SELECT
    k
  FROM t
  WHERE
    a IN (
      SELECT
        s_nationkey
      FROM supplier
    )
  UNION
  SELECT
    k
  FROM t
  WHERE
    a IN (
      SELECT
        p_size
      FROM part
    )
)
SELECT
  COUNT(*)
FROM r
WHERE
  k IN (
    SELECT
      k
    FROM t
  ) AND k IN (
    SELECT
      k
    FROM r
  );
