WITH w AS (
  SELECT
    o.o_custkey,
    o.o_orderkey,
    l.l_partkey,
    ROW_NUMBER() OVER (PARTITION BY o.o_custkey ORDER BY l.l_shipdate DESC) AS rn,
    SUM(l.l_extendedprice) OVER (PARTITION BY o.o_custkey, l.l_partkey) AS s
  FROM orders AS o
  JOIN lineitem AS l
    ON l.l_orderkey = o.o_orderkey
  WHERE
    o.o_orderdate >= CAST('1993-01-01' AS DATE)
)
SELECT
  COUNT(*)
FROM customer AS c
WHERE
  EXISTS(
    SELECT
      1
    FROM w
    WHERE
      w.o_custkey = c.c_custkey AND rn = 1
  )
  OR c.c_custkey IN (
    SELECT
      o_custkey
    FROM w
    WHERE
      s > c.c_acctbal
  )
  OR EXISTS(
    SELECT
      1
    FROM w AS a
    WHERE
      a.o_custkey = c.c_custkey
      AND a.l_partkey IN (
        SELECT
          l_partkey
        FROM w
        WHERE
          rn <= 3
      )
  );
