SELECT COUNT(*)
FROM customer c
JOIN orders o
  ON (c.c_custkey = o.o_custkey OR c.c_nationkey = MOD(o.o_orderkey, 25))
JOIN lineitem l
  ON (l.l_orderkey = o.o_orderkey OR (l.l_partkey = MOD(c.c_custkey, 200000) + 1 AND l.l_suppkey = MOD(c.c_nationkey, 10000) + 1))
JOIN supplier s
  ON (s.s_suppkey = l.l_suppkey OR s.s_nationkey = c.c_nationkey)
JOIN partsupp ps
  ON ((ps.ps_partkey = l.l_partkey AND ps.ps_suppkey = s.s_suppkey)
      OR (ps.ps_partkey = MOD(o.o_orderkey, 200000) + 1 AND ps.ps_suppkey = s.s_suppkey))
JOIN part p
  ON (p.p_partkey = ps.ps_partkey OR (p.p_brand = 'Brand#12' AND p.p_size = MOD(c.c_custkey, 50)))
JOIN nation n
  ON (n.n_nationkey = c.c_nationkey OR n.n_nationkey = s.s_nationkey)
JOIN region r
  ON (r.r_regionkey = n.n_regionkey OR r.r_name = 'EUROPE')
WHERE (o.o_orderstatus = 'F' OR o.o_orderpriority IN ('1-URGENT','2-HIGH'))
  AND (l.l_shipmode IN ('AIR','MAIL') OR l.l_returnflag = 'R')
  AND (p.p_container LIKE 'SM%' OR p.p_type LIKE '%BRASS%');
