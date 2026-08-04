WITH x AS (
  SELECT
    o_custkey AS k,
    o_orderdate AS d
  FROM orders
  GROUP BY
    o_custkey,
    o_orderdate
), y AS (
  SELECT
    o_custkey AS k,
    MAX(o_orderdate) AS d
  FROM orders
  GROUP BY
    o_custkey
)
SELECT
  COUNT(*)
FROM x
WHERE
  (k, d) IN (
    SELECT
      k,
      d
    FROM y
  )
  OR EXISTS(
    SELECT
      1
    FROM nation AS n
    WHERE
      n.n_nationkey = x.k
  );
