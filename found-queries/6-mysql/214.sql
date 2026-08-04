SELECT
  COUNT(*)
FROM part AS p
WHERE
  p.p_partkey IN (
    SELECT
      ps1.ps_partkey
    FROM partsupp AS ps1
    JOIN supplier AS s1
      ON s1.s_suppkey = ps1.ps_suppkey
    WHERE
      s1.s_nationkey = 1
  )
  AND p.p_partkey IN (
    SELECT
      ps2.ps_partkey
    FROM partsupp AS ps2
    JOIN supplier AS s2
      ON s2.s_suppkey = ps2.ps_suppkey
    WHERE
      s2.s_nationkey = 2
  )
  AND p.p_partkey IN (
    SELECT
      ps3.ps_partkey
    FROM partsupp AS ps3
    JOIN supplier AS s3
      ON s3.s_suppkey = ps3.ps_suppkey
    WHERE
      s3.s_nationkey = 3
  )
  AND p.p_partkey IN (
    SELECT
      ps4.ps_partkey
    FROM partsupp AS ps4
    JOIN supplier AS s4
      ON s4.s_suppkey = ps4.ps_suppkey
    WHERE
      s4.s_nationkey = 4
  )
  AND p.p_partkey IN (
    SELECT
      ps5.ps_partkey
    FROM partsupp AS ps5
    JOIN supplier AS s5
      ON s5.s_suppkey = ps5.ps_suppkey
    WHERE
      s5.s_nationkey = 5
  )
  AND p.p_partkey IN (
    SELECT
      ps6.ps_partkey
    FROM partsupp AS ps6
    JOIN supplier AS s6
      ON s6.s_suppkey = ps6.ps_suppkey
    WHERE
      s6.s_nationkey = 6
  )
  AND p.p_partkey IN (
    SELECT
      ps7.ps_partkey
    FROM partsupp AS ps7
    JOIN supplier AS s7
      ON s7.s_suppkey = ps7.ps_suppkey
    WHERE
      s7.s_nationkey = 7
  )
  AND p.p_partkey IN (
    SELECT
      ps8.ps_partkey
    FROM partsupp AS ps8
    JOIN supplier AS s8
      ON s8.s_suppkey = ps8.ps_suppkey
    WHERE
      s8.s_nationkey = 8
  );
