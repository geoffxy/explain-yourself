SELECT
  l_returnflag,
  l_linestatus,
  l_shipmode,
  l_shipinstruct,
  SUM(l_extendedprice * (
    1 - l_discount
  )) AS revenue,
  RANK() OVER (PARTITION BY l_returnflag ORDER BY SUM(l_extendedprice) DESC) AS r
FROM lineitem
WHERE
  (l_shipmode, l_shipinstruct) IN (
    SELECT
      l_shipmode,
      l_shipinstruct
    FROM lineitem
    WHERE
      l_receiptdate > l_commitdate
    GROUP BY
      l_shipmode,
      l_shipinstruct
    HAVING
      COUNT(DISTINCT l_orderkey) > 1000
  )
GROUP BY
  GROUPING SETS (
    (l_returnflag, l_linestatus, l_shipmode, l_shipinstruct),
    (l_returnflag, l_linestatus, l_shipmode),
    (l_returnflag, l_shipmode),
    (
      l_returnflag
    ),
    ()
  )
QUALIFY
  r <= 3;
