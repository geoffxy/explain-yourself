SELECT
  c_custkey,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_orderstatus = 'F'
  ) AS s01,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_orderstatus = 'O'
  ) AS s02,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_orderpriority = '1-URGENT'
  ) AS s03,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_orderpriority = '2-HIGH'
  ) AS s04,
  (
    SELECT
      SUM(o_totalprice)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_orderdate < CAST('1994-01-01' AS DATE)
  ) AS s05,
  (
    SELECT
      SUM(o_totalprice)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_orderdate < CAST('1995-01-01' AS DATE)
  ) AS s06,
  (
    SELECT
      AVG(o_totalprice)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_orderdate >= CAST('1995-01-01' AS DATE)
  ) AS s07,
  (
    SELECT
      AVG(o_totalprice)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_orderdate >= CAST('1996-01-01' AS DATE)
  ) AS s08,
  (
    SELECT
      MAX(o_orderdate)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_shippriority = 0
  ) AS s09,
  (
    SELECT
      MIN(o_orderdate)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_orderstatus <> 'P'
  ) AS s10,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_clerk LIKE 'Clerk#000000%'
  ) AS s11,
  (
    SELECT
      AVG(o_totalprice)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_totalprice > 100000
  ) AS s12,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_comment LIKE '%special%'
  ) AS s13,
  (
    SELECT
      MAX(o_totalprice)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_orderpriority = '5-LOW'
  ) AS s14,
  (
    SELECT
      MIN(o_totalprice)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_orderpriority = '3-MEDIUM'
  ) AS s15,
  (
    SELECT
      COUNT(DISTINCT o_orderpriority)
    FROM orders AS o
    WHERE
      o.o_custkey = c.c_custkey AND o.o_orderdate >= CAST('1993-01-01' AS DATE)
  ) AS s16,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_returnflag = 'R'
  ) AS s17,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_returnflag = 'N'
  ) AS s18,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_shipmode = 'AIR'
  ) AS s19,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_shipmode = 'RAIL'
  ) AS s20,
  (
    SELECT
      SUM(l.l_quantity)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_linestatus = 'O'
  ) AS s21,
  (
    SELECT
      SUM(l.l_quantity)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_linestatus = 'F'
  ) AS s22,
  (
    SELECT
      SUM(l.l_extendedprice)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_discount > 0.05
  ) AS s23,
  (
    SELECT
      SUM(l.l_extendedprice)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_discount < 0.03
  ) AS s24,
  (
    SELECT
      MAX(l.l_receiptdate)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_commitdate < l.l_receiptdate
  ) AS s25,
  (
    SELECT
      MIN(l.l_shipdate)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_tax > 0.02
  ) AS s26,
  (
    SELECT
      AVG(l.l_tax)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_shipinstruct = 'DELIVER IN PERSON'
  ) AS s27,
  (
    SELECT
      AVG(l.l_discount)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_shipinstruct = 'TAKE BACK RETURN'
  ) AS s28,
  (
    SELECT
      COUNT(DISTINCT l.l_partkey)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_quantity > 10
  ) AS s29,
  (
    SELECT
      COUNT(DISTINCT l.l_suppkey)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_quantity < 40
  ) AS s30,
  (
    SELECT
      MAX(l.l_extendedprice)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_shipdate < CAST('1996-01-01' AS DATE)
  ) AS s31,
  (
    SELECT
      MIN(l.l_extendedprice)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_shipdate >= CAST('1996-01-01' AS DATE)
  ) AS s32,
  (
    SELECT
      AVG(l.l_quantity)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_partkey % 2 = 0
  ) AS s33,
  (
    SELECT
      AVG(l.l_quantity)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_suppkey % 2 = 1
  ) AS s34,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    WHERE
      o.o_custkey = c.c_custkey AND p.p_brand = 'Brand#12'
  ) AS s35,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    WHERE
      o.o_custkey = c.c_custkey AND p.p_container = 'MED BOX'
  ) AS s36,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN supplier AS s
      ON s.s_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND s.s_nationkey = 1
  ) AS s37,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN supplier AS s
      ON s.s_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND s.s_acctbal > 0
  ) AS s38,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN partsupp AS ps
      ON ps.ps_partkey = l.l_partkey AND ps.ps_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND ps.ps_availqty > 100
  ) AS s39,
  (
    SELECT
      AVG(ps.ps_supplycost)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN partsupp AS ps
      ON ps.ps_partkey = l.l_partkey AND ps.ps_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND ps.ps_supplycost < 500
  ) AS s40,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN supplier AS s
      ON s.s_suppkey = l.l_suppkey
    JOIN nation AS n
      ON n.n_nationkey = s.s_nationkey
    WHERE
      o.o_custkey = c.c_custkey AND n.n_regionkey = 1
  ) AS s41,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN supplier AS s
      ON s.s_suppkey = l.l_suppkey
    JOIN nation AS n
      ON n.n_nationkey = s.s_nationkey
    WHERE
      o.o_custkey = c.c_custkey AND n.n_name = 'GERMANY'
  ) AS s42,
  (
    SELECT
      SUM(l.l_quantity)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    WHERE
      o.o_custkey = c.c_custkey AND p.p_size BETWEEN 1 AND 10
  ) AS s43,
  (
    SELECT
      SUM(l.l_extendedprice)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    WHERE
      o.o_custkey = c.c_custkey AND p.p_type LIKE 'PROMO%'
  ) AS s44,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    JOIN partsupp AS ps
      ON ps.ps_partkey = p.p_partkey AND ps.ps_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND p.p_mfgr = 'Manufacturer#1'
  ) AS s45,
  (
    SELECT
      AVG(ps.ps_availqty)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    JOIN partsupp AS ps
      ON ps.ps_partkey = p.p_partkey AND ps.ps_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND p.p_retailprice > 1000
  ) AS s46,
  (
    SELECT
      COUNT(DISTINCT p.p_brand)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    WHERE
      o.o_custkey = c.c_custkey
      AND l.l_shipdate BETWEEN CAST('1995-01-01' AS DATE) AND CAST('1996-12-31' AS DATE)
  ) AS s47,
  (
    SELECT
      COUNT(DISTINCT s.s_nationkey)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN supplier AS s
      ON s.s_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_receiptdate > l.l_commitdate
  ) AS s48,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN supplier AS s
      ON s.s_suppkey = l.l_suppkey
    JOIN nation AS n
      ON n.n_nationkey = s.s_nationkey
    JOIN region AS r
      ON r.r_regionkey = n.n_regionkey
    WHERE
      o.o_custkey = c.c_custkey AND r.r_name = 'ASIA'
  ) AS s49,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    WHERE
      o.o_custkey = c.c_custkey AND p.p_mfgr = 'Manufacturer#2'
  ) AS s50,
  (
    SELECT
      AVG(l.l_extendedprice)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    WHERE
      o.o_custkey = c.c_custkey AND p.p_brand = 'Brand#23'
  ) AS s51,
  (
    SELECT
      SUM(l.l_tax)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_shipmode = 'SHIP'
  ) AS s52,
  (
    SELECT
      SUM(l.l_discount)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    WHERE
      o.o_custkey = c.c_custkey AND l.l_shipmode = 'TRUCK'
  ) AS s53,
  (
    SELECT
      MAX(ps.ps_supplycost)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN partsupp AS ps
      ON ps.ps_partkey = l.l_partkey AND ps.ps_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND ps.ps_availqty < 5000
  ) AS s54,
  (
    SELECT
      MIN(ps.ps_supplycost)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN partsupp AS ps
      ON ps.ps_partkey = l.l_partkey AND ps.ps_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND ps.ps_comment LIKE '%regular%'
  ) AS s55,
  (
    SELECT
      COUNT(DISTINCT p.p_type)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    WHERE
      o.o_custkey = c.c_custkey AND p.p_size IN (1, 3, 5, 7)
  ) AS s56,
  (
    SELECT
      COUNT(DISTINCT p.p_container)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    WHERE
      o.o_custkey = c.c_custkey AND p.p_retailprice BETWEEN 900 AND 1200
  ) AS s57,
  (
    SELECT
      AVG(l.l_quantity)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN supplier AS s
      ON s.s_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND s.s_name LIKE 'Supplier#0000%'
  ) AS s58,
  (
    SELECT
      MAX(l.l_shipdate)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN supplier AS s
      ON s.s_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND s.s_comment LIKE '%Customer%'
  ) AS s59,
  (
    SELECT
      COUNT(*)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    JOIN supplier AS s
      ON s.s_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND p.p_size = s.s_nationkey
  ) AS s60,
  (
    SELECT
      SUM(l.l_extendedprice)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    JOIN supplier AS s
      ON s.s_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND p.p_brand LIKE 'Brand#1%' AND s.s_acctbal > 100
  ) AS s61,
  (
    SELECT
      COUNT(DISTINCT ps.ps_suppkey)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN partsupp AS ps
      ON ps.ps_partkey = l.l_partkey
    WHERE
      o.o_custkey = c.c_custkey AND ps.ps_supplycost > l.l_discount
  ) AS s62,
  (
    SELECT
      COUNT(DISTINCT ps.ps_partkey)
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN partsupp AS ps
      ON ps.ps_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey AND ps.ps_availqty > l.l_quantity
  ) AS s63,
  (
    SELECT
      AVG(l.l_extendedprice * (
        1 - l.l_discount
      ))
    FROM orders AS o
    JOIN lineitem AS l
      ON l.l_orderkey = o.o_orderkey
    JOIN part AS p
      ON p.p_partkey = l.l_partkey
    JOIN supplier AS s
      ON s.s_suppkey = l.l_suppkey
    WHERE
      o.o_custkey = c.c_custkey
      AND p.p_mfgr = 'Manufacturer#3'
      AND s.s_nationkey IN (1, 2, 3)
  ) AS s64
FROM customer AS c
WHERE
  c.c_nationkey IN (1, 2, 3)
LIMIT 50;
