SELECT COUNT(*)
FROM supplier s
JOIN nation n
  ON n.n_nationkey = s.s_nationkey
WHERE EXISTS (
  SELECT 1
  FROM part p
  WHERE EXISTS (
    SELECT 1
    FROM partsupp ps
    WHERE (ps.ps_partkey = p.p_partkey OR ps.ps_suppkey = s.s_suppkey OR ps.ps_availqty = p.p_size)
      AND EXISTS (
        SELECT 1
        FROM lineitem l
        WHERE (l.l_partkey = p.p_partkey OR l.l_suppkey = s.s_suppkey OR l.l_quantity = ps.ps_availqty)
          AND EXISTS (
            SELECT 1
            FROM orders o
            WHERE (o.o_orderkey = l.l_orderkey OR o.o_custkey = MOD(s.s_suppkey,1500000)+1 OR o.o_orderpriority = l.l_shipmode)
              AND EXISTS (
                SELECT 1
                FROM customer c
                WHERE (c.c_custkey = o.o_custkey OR c.c_nationkey = n.n_nationkey OR c.c_mktsegment = p.p_container)
                  AND (c.c_acctbal > s.s_acctbal OR o.o_totalprice > l.l_extendedprice OR c.c_comment LIKE '%' || s.s_name || '%')
              )
          )
      )
  )
)
AND (n.n_name LIKE 'A%' OR s.s_comment LIKE '%Customer%');
