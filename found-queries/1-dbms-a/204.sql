SELECT
  COUNT(*)
FROM (
  SELECT
    o_custkey,
    o_orderdate,
    SUM(o_totalprice) AS s
  FROM orders
  GROUP BY
    o_custkey,
    o_orderdate
) AS a
JOIN (
  SELECT
    o_custkey,
    o_orderdate,
    SUM(o_totalprice) AS s
  FROM orders
  GROUP BY
    o_custkey,
    o_orderdate
) AS b
  ON a.o_custkey = b.o_custkey
JOIN (
  SELECT
    o_custkey,
    o_orderdate,
    SUM(o_totalprice) AS s
  FROM orders
  GROUP BY
    o_custkey,
    o_orderdate
) AS c
  ON b.o_custkey = c.o_custkey
WHERE
  a.s > b.s OR b.s > c.s;
