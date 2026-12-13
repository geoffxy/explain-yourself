SELECT
  1
WHERE
  EXISTS(
    SELECT
      1
    FROM orders AS a, orders AS b, orders AS c, orders AS d, orders AS e, orders AS f, orders AS g, orders AS h, orders AS i, orders AS j, orders AS k
    WHERE
      a.o_custkey = b.o_custkey
      AND b.o_custkey = c.o_custkey
      AND c.o_custkey = d.o_custkey
      AND d.o_custkey = e.o_custkey
      AND e.o_custkey = f.o_custkey
      AND f.o_custkey = g.o_custkey
      AND g.o_custkey = h.o_custkey
      AND h.o_custkey = i.o_custkey
      AND i.o_custkey = j.o_custkey
      AND j.o_custkey = k.o_custkey
      AND a.o_orderdate = c.o_orderdate
      AND b.o_orderpriority = d.o_orderpriority
      AND e.o_orderstatus = f.o_orderstatus
      AND g.o_shippriority = h.o_shippriority
    LIMIT 1
  )
  AND EXISTS(
    SELECT
      1
    FROM part AS a, part AS b, part AS c, part AS d, part AS e, part AS f, part AS g, part AS h, part AS i, part AS j, part AS k
    WHERE
      a.p_brand = b.p_brand
      AND b.p_brand = c.p_brand
      AND c.p_brand = d.p_brand
      AND d.p_brand = e.p_brand
      AND e.p_brand = f.p_brand
      AND f.p_brand = g.p_brand
      AND g.p_brand = h.p_brand
      AND h.p_brand = i.p_brand
      AND i.p_brand = j.p_brand
      AND j.p_brand = k.p_brand
      AND a.p_size = c.p_size
      AND b.p_type = d.p_type
      AND e.p_container = f.p_container
      AND g.p_mfgr = h.p_mfgr
    LIMIT 1
  )
  AND EXISTS(
    SELECT
      1
    FROM supplier AS a, supplier AS b, supplier AS c, supplier AS d, supplier AS e, supplier AS f, supplier AS g, supplier AS h, supplier AS i, supplier AS j, supplier AS k
    WHERE
      a.s_nationkey = b.s_nationkey
      AND a.s_nationkey = c.s_nationkey
      AND a.s_nationkey = d.s_nationkey
      AND a.s_nationkey = e.s_nationkey
      AND a.s_nationkey = f.s_nationkey
      AND a.s_nationkey = g.s_nationkey
      AND a.s_nationkey = h.s_nationkey
      AND a.s_nationkey = i.s_nationkey
      AND a.s_nationkey = j.s_nationkey
      AND a.s_nationkey = k.s_nationkey
      AND b.s_nationkey = c.s_nationkey
      AND b.s_nationkey = d.s_nationkey
      AND b.s_nationkey = e.s_nationkey
      AND b.s_nationkey = f.s_nationkey
      AND b.s_nationkey = g.s_nationkey
      AND b.s_nationkey = h.s_nationkey
      AND b.s_nationkey = i.s_nationkey
      AND b.s_nationkey = j.s_nationkey
      AND b.s_nationkey = k.s_nationkey
      AND c.s_nationkey = d.s_nationkey
      AND c.s_nationkey = e.s_nationkey
      AND c.s_nationkey = f.s_nationkey
      AND c.s_nationkey = g.s_nationkey
      AND c.s_nationkey = h.s_nationkey
      AND c.s_nationkey = i.s_nationkey
      AND c.s_nationkey = j.s_nationkey
      AND c.s_nationkey = k.s_nationkey
      AND d.s_nationkey = e.s_nationkey
      AND d.s_nationkey = f.s_nationkey
      AND d.s_nationkey = g.s_nationkey
      AND d.s_nationkey = h.s_nationkey
      AND d.s_nationkey = i.s_nationkey
      AND d.s_nationkey = j.s_nationkey
      AND d.s_nationkey = k.s_nationkey
      AND e.s_nationkey = f.s_nationkey
      AND e.s_nationkey = g.s_nationkey
      AND e.s_nationkey = h.s_nationkey
      AND e.s_nationkey = i.s_nationkey
      AND e.s_nationkey = j.s_nationkey
      AND e.s_nationkey = k.s_nationkey
      AND f.s_nationkey = g.s_nationkey
      AND f.s_nationkey = h.s_nationkey
      AND f.s_nationkey = i.s_nationkey
      AND f.s_nationkey = j.s_nationkey
      AND f.s_nationkey = k.s_nationkey
      AND g.s_nationkey = h.s_nationkey
      AND g.s_nationkey = i.s_nationkey
      AND g.s_nationkey = j.s_nationkey
      AND g.s_nationkey = k.s_nationkey
      AND h.s_nationkey = i.s_nationkey
      AND h.s_nationkey = j.s_nationkey
      AND h.s_nationkey = k.s_nationkey
      AND i.s_nationkey = j.s_nationkey
      AND i.s_nationkey = k.s_nationkey
      AND j.s_nationkey = k.s_nationkey
      AND a.s_acctbal = b.s_acctbal
      AND a.s_acctbal = c.s_acctbal
      AND b.s_acctbal = d.s_acctbal
      AND c.s_acctbal = e.s_acctbal
      AND a.s_name = b.s_name
      AND c.s_phone = d.s_phone
    LIMIT 1
  );
