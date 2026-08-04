WITH q AS (
  SELECT
    o_orderkey AS k,
    o_custkey AS v
  FROM orders
  WHERE
    o_orderdate >= CAST('1995-01-01' AS DATE)
  UNION ALL
  SELECT
    l_orderkey,
    l_suppkey
  FROM lineitem
  WHERE
    l_shipdate >= CAST('1995-01-01' AS DATE)
)
SELECT
  COUNT(*)
FROM q AS a
WHERE
  EXISTS(
    SELECT
      1
    FROM q AS b
    WHERE
      b.k = a.k AND b.v <> a.v
  )
  AND EXISTS(
    SELECT
      1
    FROM (
      SELECT
        k
      FROM q
      GROUP BY
        k
      HAVING
        COUNT(*) > 1
    ) AS g
    WHERE
      g.k = a.k
  );
