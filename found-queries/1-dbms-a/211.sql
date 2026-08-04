WITH u AS (
  SELECT
    l_orderkey AS k,
    l_partkey AS p
  FROM lineitem
  WHERE
    l_shipmode = 'AIR'
  UNION ALL
  SELECT
    l_orderkey,
    l_partkey
  FROM lineitem
  WHERE
    l_shipmode = 'RAIL'
  UNION ALL
  SELECT
    l_orderkey,
    l_partkey
  FROM lineitem
  WHERE
    l_shipmode = 'SHIP'
  UNION ALL
  SELECT
    l_orderkey,
    l_partkey
  FROM lineitem
  WHERE
    l_shipmode = 'TRUCK'
  UNION ALL
  SELECT
    l_orderkey,
    l_partkey
  FROM lineitem
  WHERE
    l_shipmode = 'MAIL'
  UNION ALL
  SELECT
    l_orderkey,
    l_partkey
  FROM lineitem
  WHERE
    l_shipmode = 'FOB'
)
SELECT
  COUNT(*)
FROM u AS a
JOIN u AS b
  USING (k)
JOIN u AS c
  USING (k)
JOIN u AS d
  USING (k)
WHERE
  a.p < b.p AND c.p <> d.p;
