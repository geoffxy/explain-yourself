SELECT
  COUNT(*)
FROM lineitem AS l
WHERE
  (l.l_partkey, l.l_suppkey) IN (
    SELECT
      ps.ps_partkey,
      ps.ps_suppkey
    FROM partsupp AS ps
    WHERE
      ps.ps_availqty > 100
  )
  AND NOT (l.l_orderkey, l.l_linenumber) IN (
    SELECT
      l2.l_orderkey,
      l2.l_linenumber
    FROM lineitem AS l2
    WHERE
      l2.l_shipdate > l.l_commitdate
  );
