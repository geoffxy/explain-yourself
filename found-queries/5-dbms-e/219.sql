SELECT
  COUNT(*)
FROM part AS p
WHERE
  p.p_partkey IN (
    SELECT
      l1.l_partkey
    FROM lineitem AS l1
    WHERE
      l1.l_orderkey IN (
        SELECT
          l2.l_orderkey
        FROM lineitem AS l2
        WHERE
          l2.l_suppkey IN (
            SELECT
              l3.l_suppkey
            FROM lineitem AS l3
            WHERE
              l3.l_partkey IN (
                SELECT
                  l4.l_partkey
                FROM lineitem AS l4
                WHERE
                  l4.l_orderkey IN (
                    SELECT
                      l5.l_orderkey
                    FROM lineitem AS l5
                    WHERE
                      l5.l_suppkey = p.p_size
                  )
              )
          )
      )
  );
