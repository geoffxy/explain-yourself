WITH q AS (
  SELECT
    l_partkey,
    l_suppkey
  FROM lineitem
  WHERE
    l_shipdate >= CAST('1995-01-01' AS DATE)
  UNION
  SELECT
    ps_partkey,
    ps_suppkey
  FROM partsupp
  WHERE
    ps_availqty > 0
)
SELECT
  q1.l_partkey
FROM q AS q1
JOIN q AS q2
  ON q2.l_suppkey = q1.l_suppkey AND q2.l_partkey <> q1.l_partkey
LIMIT 10;
