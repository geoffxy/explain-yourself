WITH q AS (
  SELECT
    c_custkey AS k
  FROM customer
  WHERE
    c_nationkey IN (1, 2, 3)
  INTERSECT
  SELECT
    o_custkey AS k
  FROM orders
  WHERE
    o_orderdate >= CAST('1995-01-01' AS DATE)
  EXCEPT
  SELECT
    s_suppkey AS k
  FROM supplier
  WHERE
    s_acctbal < 0
)
SELECT
  COUNT(*)
FROM q AS q1
JOIN q AS q2
  ON q1.k = q2.k;
