SELECT
  COUNT(*)
FROM (
  SELECT
    c_custkey,
    c_nationkey,
    COUNT(*) OVER (PARTITION BY c_nationkey) AS ncnt
  FROM customer
) AS a
JOIN (
  SELECT
    c_custkey,
    c_nationkey,
    COUNT(*) OVER (PARTITION BY c_nationkey) AS ncnt
  FROM customer
) AS b
  ON a.c_nationkey = b.c_nationkey
WHERE
  a.ncnt = b.ncnt;
