WITH x AS (
  SELECT
    c.c_nationkey,
    o.o_orderpriority,
    COUNT(*) AS cnt,
    SUM(o.o_totalprice) AS total
  FROM customer AS c
  JOIN orders AS o
    ON o.o_custkey = c.c_custkey
  GROUP BY
    c.c_nationkey,
    o.o_orderpriority
)
SELECT
  SUM(total)
FROM x
WHERE
  c_nationkey IN (
    SELECT
      c_nationkey
    FROM x
    WHERE
      cnt > 10
  )
UNION ALL
SELECT
  SUM(total)
FROM x
WHERE
  o_orderpriority IN (
    SELECT
      o_orderpriority
    FROM x
    GROUP BY
      o_orderpriority
    HAVING
      SUM(cnt) > 100
  )
EXCEPT
SELECT
  SUM(total)
FROM x
WHERE
  EXISTS(
    SELECT
      1
    FROM x AS y
    WHERE
      y.c_nationkey = x.c_nationkey AND y.total > x.total
  );
