SELECT
  COUNT(*)
FROM (
  SELECT
    o_custkey AS k,
    MAX(o_totalprice) AS s
  FROM orders
  GROUP BY
    o_custkey
) AS y
WHERE
  EXISTS(
    SELECT
      1
    FROM customer AS c
    WHERE
      c.c_custkey = y.k AND c.c_acctbal < y.s
  );
