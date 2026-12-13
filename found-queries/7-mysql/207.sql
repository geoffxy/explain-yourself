SELECT
  COUNT(*)
FROM part AS p0
WHERE
  p0.p_partkey IN (
    SELECT
      ps1.ps_partkey
    FROM partsupp AS ps1
    WHERE
      ps1.ps_suppkey IN (
        SELECT
          l1.l_suppkey
        FROM lineitem AS l1
        WHERE
          l1.l_partkey IN (
            SELECT
              ps2.ps_partkey
            FROM partsupp AS ps2
            WHERE
              ps2.ps_suppkey IN (
                SELECT
                  l2.l_suppkey
                FROM lineitem AS l2
                WHERE
                  l2.l_partkey IN (
                    SELECT
                      ps3.ps_partkey
                    FROM partsupp AS ps3
                    WHERE
                      ps3.ps_suppkey IN (
                        SELECT
                          l3.l_suppkey
                        FROM lineitem AS l3
                        WHERE
                          l3.l_partkey IN (
                            SELECT
                              ps4.ps_partkey
                            FROM partsupp AS ps4
                            WHERE
                              ps4.ps_suppkey IN (
                                SELECT
                                  l4.l_suppkey
                                FROM lineitem AS l4
                                WHERE
                                  l4.l_partkey IN (
                                    SELECT
                                      ps5.ps_partkey
                                    FROM partsupp AS ps5
                                    WHERE
                                      ps5.ps_suppkey IN (
                                        SELECT
                                          l5.l_suppkey
                                        FROM lineitem AS l5
                                        WHERE
                                          l5.l_partkey IN (
                                            SELECT
                                              ps6.ps_partkey
                                            FROM partsupp AS ps6
                                            WHERE
                                              ps6.ps_suppkey IN (
                                                SELECT
                                                  l6.l_suppkey
                                                FROM lineitem AS l6
                                                WHERE
                                                  l6.l_partkey IN (
                                                    SELECT
                                                      ps7.ps_partkey
                                                    FROM partsupp AS ps7
                                                    WHERE
                                                      ps7.ps_suppkey IN (
                                                        SELECT
                                                          l7.l_suppkey
                                                        FROM lineitem AS l7
                                                        WHERE
                                                          l7.l_partkey IN (
                                                            SELECT
                                                              ps8.ps_partkey
                                                            FROM partsupp AS ps8
                                                            WHERE
                                                              ps8.ps_suppkey IN (
                                                                SELECT
                                                                  l8.l_suppkey
                                                                FROM lineitem AS l8
                                                                WHERE
                                                                  l8.l_partkey IN (
                                                                    SELECT
                                                                      ps9.ps_partkey
                                                                    FROM partsupp AS ps9
                                                                    WHERE
                                                                      ps9.ps_suppkey IN (
                                                                        SELECT
                                                                          l9.l_suppkey
                                                                        FROM lineitem AS l9
                                                                        WHERE
                                                                          l9.l_partkey IN (
                                                                            SELECT
                                                                              ps10.ps_partkey
                                                                            FROM partsupp AS ps10
                                                                            WHERE
                                                                              ps10.ps_suppkey BETWEEN 1 AND 100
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
