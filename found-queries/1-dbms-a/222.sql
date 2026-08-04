SELECT
  *
FROM (
  SELECT
    o_orderkey,
    o_custkey,
    o_totalprice,
    DENSE_RANK() OVER (PARTITION BY o_custkey ORDER BY o_totalprice DESC) AS r
  FROM orders
) AS o
WHERE
  r <= 2
  AND o_totalprice > (
    SELECT
      AVG(l_extendedprice)
    FROM lineitem
    WHERE
      l_orderkey = o.o_orderkey
  );
