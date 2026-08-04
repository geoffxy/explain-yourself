WITH totals AS (
  SELECT
    l_orderkey,
    SUM(l_extendedprice * (
      1 - l_discount
    )) AS rev
  FROM lineitem
  GROUP BY
    l_orderkey
)
SELECT
  COUNT(*)
FROM orders AS o
WHERE
  o.o_orderkey IN (
    SELECT
      l_orderkey
    FROM totals
    WHERE
      rev > o.o_totalprice * 0.1
  )
  OR o.o_orderkey IN (
    SELECT
      l_orderkey
    FROM totals
    WHERE
      rev < o.o_totalprice * 0.9
  );
