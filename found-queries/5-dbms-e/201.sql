SELECT
  COUNT(*)
FROM orders AS o
WHERE
  EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey
      AND l.l_extendedprice > (
        SELECT
          AVG(a.l_extendedprice)
        FROM lineitem AS a
        WHERE
          a.l_partkey = l.l_partkey OR a.l_suppkey = o.o_custkey % 10000
      )
      AND l.l_discount < (
        SELECT
          AVG(b.l_discount)
        FROM lineitem AS b
        WHERE
          b.l_orderkey = o.o_orderkey OR b.l_partkey = l.l_partkey
      )
      AND l.l_quantity > (
        SELECT
          MIN(c.l_quantity)
        FROM lineitem AS c
        WHERE
          c.l_orderkey = o.o_orderkey OR c.l_suppkey = l.l_suppkey
      )
      AND l.l_tax < (
        SELECT
          MAX(d.l_tax)
        FROM lineitem AS d
        WHERE
          d.l_partkey = l.l_partkey OR d.l_orderkey = o.o_orderkey
      )
  )
UNION ALL
SELECT
  COUNT(*)
FROM orders AS o
WHERE
  EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey
      AND l.l_extendedprice < (
        SELECT
          SUM(e.l_extendedprice)
        FROM lineitem AS e
        WHERE
          e.l_orderkey = o.o_orderkey OR e.l_partkey = l.l_suppkey
      )
      AND l.l_quantity < (
        SELECT
          MAX(f.l_quantity)
        FROM lineitem AS f
        WHERE
          f.l_suppkey = l.l_suppkey OR f.l_partkey = o.o_custkey
      )
      AND l.l_discount > (
        SELECT
          MIN(g.l_discount)
        FROM lineitem AS g
        WHERE
          g.l_orderkey = o.o_orderkey OR g.l_partkey = l.l_partkey + 1
      )
      AND l.l_tax > (
        SELECT
          MIN(h.l_tax)
        FROM lineitem AS h
        WHERE
          h.l_orderkey = o.o_orderkey OR h.l_suppkey = l.l_suppkey + 1
      )
  )
UNION ALL
SELECT
  COUNT(*)
FROM orders AS o
WHERE
  EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey
      AND l.l_extendedprice <> (
        SELECT
          MAX(i.l_extendedprice)
        FROM lineitem AS i
        WHERE
          i.l_partkey = l.l_partkey OR i.l_orderkey = o.o_orderkey + 1
      )
      AND l.l_quantity <> (
        SELECT
          AVG(j.l_quantity)
        FROM lineitem AS j
        WHERE
          j.l_suppkey = l.l_suppkey OR j.l_partkey = o.o_custkey + 1
      )
      AND l.l_discount >= (
        SELECT
          MIN(k.l_discount)
        FROM lineitem AS k
        WHERE
          k.l_orderkey = o.o_orderkey OR k.l_partkey = l.l_partkey + 2
      )
      AND l.l_tax <= (
        SELECT
          MAX(m.l_tax)
        FROM lineitem AS m
        WHERE
          m.l_suppkey = l.l_suppkey OR m.l_orderkey = o.o_orderkey + 2
      )
  )
UNION ALL
SELECT
  COUNT(*)
FROM orders AS o
WHERE
  EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey
      AND l.l_extendedprice >= (
        SELECT
          MIN(n.l_extendedprice)
        FROM lineitem AS n
        WHERE
          n.l_partkey = l.l_partkey OR n.l_suppkey = o.o_custkey % 10000 + 3
      )
      AND l.l_quantity <= (
        SELECT
          MAX(p.l_quantity)
        FROM lineitem AS p
        WHERE
          p.l_orderkey = o.o_orderkey OR p.l_partkey = l.l_partkey + 3
      )
      AND l.l_discount <> (
        SELECT
          AVG(q.l_discount)
        FROM lineitem AS q
        WHERE
          q.l_suppkey = l.l_suppkey OR q.l_orderkey = o.o_orderkey + 3
      )
      AND l.l_tax <> (
        SELECT
          AVG(r.l_tax)
        FROM lineitem AS r
        WHERE
          r.l_partkey = l.l_partkey OR r.l_suppkey = l.l_suppkey + 3
      )
  );
