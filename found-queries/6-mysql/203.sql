SELECT
  1
FROM customer AS c1, customer AS c2, orders AS o1, orders AS o2, lineitem AS l1, lineitem AS l2, partsupp AS ps1, partsupp AS ps2, supplier AS s1, supplier AS s2, part AS p, nation AS n, region AS r
WHERE
  (
    c1.c_custkey = o1.o_custkey
    AND o1.o_orderkey = l1.l_orderkey
    AND l1.l_partkey = p.p_partkey
  )
  OR (
    c2.c_custkey = o2.o_custkey
    AND o2.o_orderkey = l2.l_orderkey
    AND l2.l_partkey = ps1.ps_partkey
  )
  OR (
    l1.l_suppkey = s1.s_suppkey
    AND s1.s_nationkey = n.n_nationkey
    AND n.n_regionkey = r.r_regionkey
  )
  OR (
    l2.l_suppkey = ps2.ps_suppkey
    AND ps2.ps_suppkey = s2.s_suppkey
    AND c1.c_nationkey = n.n_nationkey
  )
  OR (
    c1.c_custkey = c2.c_custkey
    AND o1.o_totalprice > o2.o_totalprice
    AND p.p_size IN (1, 2, 3)
  )
  OR (
    o1.o_orderdate = o2.o_orderdate
    AND l1.l_quantity = l2.l_quantity
    AND r.r_name = 'ASIA'
  )
  OR (
    ps1.ps_partkey = p.p_partkey AND c2.c_mktsegment = 'BUILDING' AND s1.s_acctbal > 0
  )
  OR (
    ps2.ps_partkey = p.p_partkey
    AND c1.c_mktsegment = 'AUTOMOBILE'
    AND s2.s_acctbal > 0
  )
  OR (
    n.n_nationkey = c1.c_nationkey
    AND o1.o_orderstatus = 'O'
    AND l2.l_shipmode = 'AIR'
  )
  OR (
    n.n_nationkey = c2.c_nationkey
    AND o2.o_orderpriority = '1-URGENT'
    AND l1.l_returnflag = 'R'
  )
  OR (
    p.p_partkey = l2.l_partkey
    AND ps1.ps_suppkey = l1.l_suppkey
    AND o1.o_shippriority = o2.o_shippriority
  )
  OR (
    p.p_partkey = l1.l_partkey
    AND ps2.ps_suppkey = l2.l_suppkey
    AND s1.s_nationkey = s2.s_nationkey
  )
  OR (
    s1.s_suppkey = l2.l_suppkey
    AND c1.c_acctbal < c2.c_acctbal
    AND p.p_brand = 'Brand#11'
  )
  OR (
    s2.s_suppkey = l1.l_suppkey
    AND c1.c_acctbal > c2.c_acctbal
    AND p.p_brand = 'Brand#12'
  )
  OR (
    r.r_regionkey = n.n_regionkey AND ps1.ps_supplycost < 100 AND l1.l_discount < 0.05
  )
  OR (
    r.r_regionkey = n.n_regionkey AND ps2.ps_availqty > 100 AND l2.l_discount < 0.07
  )
LIMIT 1;
