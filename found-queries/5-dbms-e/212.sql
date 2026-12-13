SELECT
  COUNT(*)
FROM lineitem AS a
WHERE
  (
    (a.l_orderkey, a.l_partkey) IN (
      SELECT
        b.l_orderkey,
        b.l_partkey
      FROM lineitem AS b
      WHERE
        b.l_suppkey = a.l_suppkey
    )
    OR (a.l_orderkey, a.l_suppkey) IN (
      SELECT
        c.l_orderkey,
        c.l_suppkey
      FROM lineitem AS c
      WHERE
        c.l_partkey = a.l_partkey
    )
  )
  AND (
    (a.l_partkey, a.l_suppkey) IN (
      SELECT
        d.l_partkey,
        d.l_suppkey
      FROM lineitem AS d
      WHERE
        d.l_orderkey = a.l_orderkey
    )
    OR (a.l_orderkey, a.l_linenumber) IN (
      SELECT
        e.l_orderkey,
        e.l_linenumber
      FROM lineitem AS e
      WHERE
        e.l_discount = a.l_discount
    )
  )
  AND (
    (a.l_partkey, a.l_linenumber) IN (
      SELECT
        f.l_partkey,
        f.l_linenumber
      FROM lineitem AS f
      WHERE
        f.l_suppkey = a.l_suppkey
    )
    OR (a.l_suppkey, a.l_linenumber) IN (
      SELECT
        g.l_suppkey,
        g.l_linenumber
      FROM lineitem AS g
      WHERE
        g.l_partkey = a.l_partkey
    )
  )
  AND (
    (a.l_orderkey, a.l_discount) IN (
      SELECT
        h.l_orderkey,
        h.l_discount
      FROM lineitem AS h
      WHERE
        h.l_linenumber = a.l_linenumber
    )
    OR (a.l_suppkey, a.l_discount) IN (
      SELECT
        i.l_suppkey,
        i.l_discount
      FROM lineitem AS i
      WHERE
        i.l_orderkey = a.l_orderkey
    )
  )
  AND (
    (a.l_partkey, a.l_discount) IN (
      SELECT
        j.l_partkey,
        j.l_discount
      FROM lineitem AS j
      WHERE
        j.l_linenumber = a.l_linenumber
    )
    OR (a.l_linenumber, a.l_discount) IN (
      SELECT
        k.l_linenumber,
        k.l_discount
      FROM lineitem AS k
      WHERE
        k.l_suppkey = a.l_suppkey
    )
  );
