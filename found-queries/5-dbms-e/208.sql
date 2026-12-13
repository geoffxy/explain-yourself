SELECT
  COUNT(*)
FROM orders AS o
WHERE
  EXISTS(
    SELECT
      1
    FROM lineitem AS a
    WHERE
      a.l_orderkey = o.o_orderkey
      AND EXISTS(
        SELECT
          1
        FROM lineitem AS b
        WHERE
          b.l_partkey = a.l_partkey
          AND EXISTS(
            SELECT
              1
            FROM lineitem AS c
            WHERE
              c.l_suppkey = b.l_suppkey
              AND EXISTS(
                SELECT
                  1
                FROM lineitem AS d
                WHERE
                  d.l_orderkey = c.l_orderkey
                  AND EXISTS(
                    SELECT
                      1
                    FROM lineitem AS e
                    WHERE
                      e.l_partkey = d.l_partkey
                      AND EXISTS(
                        SELECT
                          1
                        FROM lineitem AS f
                        WHERE
                          f.l_suppkey = e.l_suppkey
                          AND EXISTS(
                            SELECT
                              1
                            FROM lineitem AS g
                            WHERE
                              g.l_orderkey = f.l_orderkey
                              AND EXISTS(
                                SELECT
                                  1
                                FROM lineitem AS h
                                WHERE
                                  h.l_partkey = g.l_partkey
                                  AND EXISTS(
                                    SELECT
                                      1
                                    FROM lineitem AS i
                                    WHERE
                                      i.l_suppkey = h.l_suppkey
                                      AND EXISTS(
                                        SELECT
                                          1
                                        FROM lineitem AS j
                                        WHERE
                                          j.l_orderkey = i.l_orderkey
                                          AND EXISTS(
                                            SELECT
                                              1
                                            FROM lineitem AS k
                                            WHERE
                                              k.l_partkey = j.l_partkey
                                              AND EXISTS(
                                                SELECT
                                                  1
                                                FROM lineitem AS m
                                                WHERE
                                                  m.l_suppkey = k.l_suppkey
                                                  AND EXISTS(
                                                    SELECT
                                                      1
                                                    FROM lineitem AS n
                                                    WHERE
                                                      n.l_orderkey = m.l_orderkey
                                                      AND EXISTS(
                                                        SELECT
                                                          1
                                                        FROM lineitem AS q
                                                        WHERE
                                                          q.l_partkey = n.l_partkey
                                                          AND EXISTS(
                                                            SELECT
                                                              1
                                                            FROM lineitem AS r
                                                            WHERE
                                                              r.l_suppkey = q.l_suppkey
                                                              AND EXISTS(
                                                                SELECT
                                                                  1
                                                                FROM lineitem AS t
                                                                WHERE
                                                                  t.l_orderkey = r.l_orderkey
                                                                  AND EXISTS(
                                                                    SELECT
                                                                      1
                                                                    FROM lineitem AS u
                                                                    WHERE
                                                                      u.l_partkey = t.l_partkey
                                                                      AND EXISTS(
                                                                        SELECT
                                                                          1
                                                                        FROM lineitem AS v
                                                                        WHERE
                                                                          v.l_suppkey = u.l_suppkey
                                                                          AND EXISTS(
                                                                            SELECT
                                                                              1
                                                                            FROM lineitem AS w
                                                                            WHERE
                                                                              w.l_orderkey = v.l_orderkey
                                                                              AND EXISTS(
                                                                                SELECT
                                                                                  1
                                                                                FROM lineitem AS x
                                                                                WHERE
                                                                                  x.l_partkey = w.l_partkey
                                                                                  AND EXISTS(
                                                                                    SELECT
                                                                                      1
                                                                                    FROM lineitem AS y
                                                                                    WHERE
                                                                                      y.l_suppkey = x.l_suppkey
                                                                                      AND EXISTS(
                                                                                        SELECT
                                                                                          1
                                                                                        FROM lineitem AS z
                                                                                        WHERE
                                                                                          z.l_orderkey = y.l_orderkey
                                                                                          AND EXISTS(
                                                                                            SELECT
                                                                                              1
                                                                                            FROM lineitem AS aa
                                                                                            WHERE
                                                                                              aa.l_partkey = z.l_partkey
                                                                                              AND EXISTS(
                                                                                                SELECT
                                                                                                  1
                                                                                                FROM lineitem AS ab
                                                                                                WHERE
                                                                                                  ab.l_orderkey = o.o_orderkey
                                                                                                  AND ab.l_partkey = a.l_partkey
                                                                                                  AND ab.l_suppkey = b.l_suppkey
                                                                                                  AND ab.l_linenumber = aa.l_linenumber
                                                                                              )
                                                                                          )
                                                                                      )
                                                                                  )
                                                                              )
                                                                          )
                                                                      )
                                                                  )
                                                              )
                                                          )
                                                      )
                                                  )
                                              )
                                          )
                                      )
                                  )
                              )
                          )
                      )
                  )
              )
          )
      )
  );
