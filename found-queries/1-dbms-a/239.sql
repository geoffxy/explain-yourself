WITH w AS (
  SELECT
    o_custkey AS k,
    o_orderkey AS v,
    ROW_NUMBER() OVER (PARTITION BY o_custkey ORDER BY o_orderdate) AS rn
  FROM orders
), f AS (
  SELECT
    k,
    v
  FROM w
  WHERE
    rn = 1
  UNION ALL
  SELECT
    k,
    v
  FROM w
  WHERE
    rn = 2
)
SELECT
  COUNT(*)
FROM f AS x
WHERE
  v = (
    SELECT
      MAX(v)
    FROM f AS y
    WHERE
      y.k = x.k
  );
