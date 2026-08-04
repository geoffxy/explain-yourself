WITH u AS (
  SELECT
    c_custkey,
    COUNT(*) AS x
  FROM customer
  JOIN orders
    ON c_custkey = o_custkey
  GROUP BY
    c_custkey
  UNION ALL
  SELECT
    c_custkey,
    COUNT(*) AS x
  FROM customer
  JOIN orders
    ON c_custkey = o_custkey
  WHERE
    EXISTS(
      SELECT
        1
      FROM lineitem
      WHERE
        l_orderkey = o_orderkey AND l_discount > 0.05
    )
  GROUP BY
    c_custkey
  UNION ALL
  SELECT
    c_custkey,
    COUNT(*) AS x
  FROM customer
  JOIN orders
    ON c_custkey = o_custkey
  WHERE
    NOT EXISTS(
      SELECT
        1
      FROM lineitem
      WHERE
        l_orderkey = o_orderkey AND l_discount > 0.05
    )
  GROUP BY
    c_custkey
)
SELECT
  COUNT(*)
FROM u AS a
JOIN u AS b
  USING (c_custkey)
WHERE
  a.x = b.x;
