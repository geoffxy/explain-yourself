WITH co AS (
  SELECT
    o.o_orderkey,
    o.o_orderdate,
    o.o_orderpriority,
    o.o_orderstatus,
    o.o_clerk,
    c.c_nationkey
  FROM orders AS o
  JOIN customer AS c
    ON o.o_custkey = c.c_custkey
)
SELECT
  COUNT(*)
FROM co AS a, co AS b, co AS c, co AS d, co AS e, co AS f
WHERE
  a.c_nationkey = b.c_nationkey
  AND a.c_nationkey = c.c_nationkey
  AND a.c_nationkey = d.c_nationkey
  AND a.c_nationkey = e.c_nationkey
  AND a.c_nationkey = f.c_nationkey
  AND a.o_orderdate < b.o_orderdate
  AND a.o_orderdate < c.o_orderdate
  AND a.o_orderdate < d.o_orderdate
  AND a.o_orderdate < e.o_orderdate
  AND a.o_orderdate < f.o_orderdate
  AND b.o_orderpriority = c.o_orderpriority
  AND c.o_orderstatus = d.o_orderstatus
  AND e.o_clerk = f.o_clerk;
