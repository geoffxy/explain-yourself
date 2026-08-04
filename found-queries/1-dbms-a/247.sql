WITH return_pricing AS (
  SELECT
    l_returnflag,
    AVG(l_quantity) AS avg_quantity
  FROM
    lineitem
  WHERE
    l_shipdate >= date '1994-09-01'
    AND EXISTS (
      SELECT 1
      FROM orders
      WHERE
        o_orderkey = l_orderkey
        AND o_orderpriority = '1-URGENT'
    )
  GROUP BY
    l_returnflag
  ORDER BY
    l_returnflag
)
SELECT
  l_returnflag,
  SUM(l_extendedprice *(1 - l_discount)) AS sum_disc_price
FROM
  lineitem l1
WHERE
  l1.l_returnflag IN (SELECT l_returnflag FROM return_pricing)
  AND l1.l_quantity > (
    SELECT avg_quantity FROM return_pricing WHERE l_returnflag = l1.l_returnflag
  )
  AND l1.l_partkey IN (
    SELECT ps_partkey
    FROM partsupp
    GROUP BY ps_partkey
    HAVING SUM(ps_availqty) > 8
  )
GROUP BY
  l1.l_returnflag
ORDER BY
  l1.l_returnflag;
