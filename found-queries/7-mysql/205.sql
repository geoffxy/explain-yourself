SELECT
  COUNT(*)
FROM region AS a
WHERE
  EXISTS(
    SELECT
      1
    FROM region AS b, region AS c, region AS d, region AS e, region AS f, region AS g, region AS h, region AS i, region AS j, region AS k, region AS m, region AS n
    WHERE
      a.r_regionkey = b.r_regionkey
      OR b.r_regionkey = c.r_regionkey
      OR c.r_regionkey = d.r_regionkey
      OR d.r_regionkey = e.r_regionkey
      OR e.r_regionkey = f.r_regionkey
      OR f.r_regionkey = g.r_regionkey
      OR g.r_regionkey = h.r_regionkey
      OR h.r_regionkey = i.r_regionkey
      OR i.r_regionkey = j.r_regionkey
      OR j.r_regionkey = k.r_regionkey
      OR k.r_regionkey = m.r_regionkey
      OR m.r_regionkey = n.r_regionkey
  );
