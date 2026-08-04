WITH per_order AS (
  SELECT l_orderkey,
         SUM(l_extendedprice * (1 - l_discount)) AS rev
  FROM lineitem
  GROUP BY l_orderkey
),
per_cust AS (
  SELECT o.o_custkey,
         SUM(p.rev) AS cust_rev
  FROM orders o
  JOIN per_order p ON p.l_orderkey = o.o_orderkey
  GROUP BY o.o_custkey
),
scored AS (
  SELECT
    o.o_orderkey,
    o.o_custkey,
    p.rev,
    c.cust_rev,
    NTILE(100) OVER (ORDER BY p.rev) AS rev_bucket,
    NTILE(100) OVER (ORDER BY c.cust_rev) AS cust_bucket
  FROM orders o
  JOIN per_order p ON p.l_orderkey = o.o_orderkey
  JOIN per_cust c ON c.o_custkey = o.o_custkey
)
SELECT rev_bucket, cust_bucket, COUNT(*) AS cnt, AVG(rev) AS avg_rev
FROM scored
GROUP BY rev_bucket, cust_bucket
ORDER BY rev_bucket, cust_bucket
LIMIT 200;
