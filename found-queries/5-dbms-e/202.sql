WITH q AS (
  SELECT
    l_orderkey AS k1,
    l_partkey AS k2,
    l_suppkey AS k3,
    l_linenumber AS k4,
    l_discount AS k5,
    l_tax AS k6,
    l_quantity AS k7,
    l_extendedprice AS k8
  FROM lineitem
)
SELECT
  COUNT(*)
FROM q AS a
JOIN q AS b
  ON (
    a.k1 = b.k1 OR a.k2 = b.k2
  )
JOIN q AS c
  ON (
    a.k1 = c.k1 OR a.k3 = c.k3
  ) AND (
    b.k2 = c.k2 OR b.k3 = c.k3
  )
JOIN q AS d
  ON (
    a.k1 = d.k1 OR a.k4 = d.k4
  )
  AND (
    b.k2 = d.k2 OR b.k4 = d.k4
  )
  AND (
    c.k3 = d.k3 OR c.k4 = d.k4
  )
JOIN q AS e
  ON (
    a.k1 = e.k1 OR a.k5 = e.k5
  )
  AND (
    b.k2 = e.k2 OR b.k5 = e.k5
  )
  AND (
    c.k3 = e.k3 OR c.k5 = e.k5
  )
  AND (
    d.k4 = e.k4 OR d.k5 = e.k5
  )
JOIN q AS f
  ON (
    a.k1 = f.k1 OR a.k6 = f.k6
  )
  AND (
    b.k2 = f.k2 OR b.k6 = f.k6
  )
  AND (
    c.k3 = f.k3 OR c.k6 = f.k6
  )
  AND (
    d.k4 = f.k4 OR d.k6 = f.k6
  )
  AND (
    e.k5 = f.k5 OR e.k6 = f.k6
  )
JOIN q AS g
  ON (
    a.k1 = g.k1 OR a.k7 = g.k7
  )
  AND (
    b.k2 = g.k2 OR b.k7 = g.k7
  )
  AND (
    c.k3 = g.k3 OR c.k7 = g.k7
  )
  AND (
    d.k4 = g.k4 OR d.k7 = g.k7
  )
  AND (
    e.k5 = g.k5 OR e.k7 = g.k7
  )
  AND (
    f.k6 = g.k6 OR f.k7 = g.k7
  )
JOIN q AS h
  ON (
    a.k1 = h.k1 OR a.k8 = h.k8
  )
  AND (
    b.k2 = h.k2 OR b.k8 = h.k8
  )
  AND (
    c.k3 = h.k3 OR c.k8 = h.k8
  )
  AND (
    d.k4 = h.k4 OR d.k8 = h.k8
  )
  AND (
    e.k5 = h.k5 OR e.k8 = h.k8
  )
  AND (
    f.k6 = h.k6 OR f.k8 = h.k8
  )
  AND (
    g.k7 = h.k7 OR g.k8 = h.k8
  );
