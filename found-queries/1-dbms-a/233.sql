WITH x AS (
  SELECT
    l_orderkey AS k
  FROM lineitem
  WHERE
    l_shipmode = 'AIR'
  UNION
  SELECT
    o_orderkey
  FROM orders
  WHERE
    o_orderstatus = 'F'
)
SELECT
  COUNT(*)
FROM x
WHERE
  k IN (
    SELECT
      k
    FROM x
  );
