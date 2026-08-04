SELECT
  COUNT(*)
FROM nation AS n0
WHERE
  n0.n_regionkey IN (
    SELECT
      n1.n_regionkey
    FROM nation AS n1
    WHERE
      n1.n_nationkey = n0.n_nationkey OR n1.n_regionkey = n0.n_regionkey
  )
  AND n0.n_regionkey IN (
    SELECT
      n2.n_regionkey
    FROM nation AS n2
    WHERE
      n2.n_nationkey = n0.n_nationkey OR n2.n_regionkey = n0.n_regionkey
  )
  AND n0.n_regionkey IN (
    SELECT
      n3.n_regionkey
    FROM nation AS n3
    WHERE
      n3.n_nationkey = n0.n_nationkey OR n3.n_regionkey = n0.n_regionkey
  )
  AND n0.n_regionkey IN (
    SELECT
      n4.n_regionkey
    FROM nation AS n4
    WHERE
      n4.n_nationkey = n0.n_nationkey OR n4.n_regionkey = n0.n_regionkey
  )
  AND n0.n_regionkey IN (
    SELECT
      n5.n_regionkey
    FROM nation AS n5
    WHERE
      n5.n_nationkey = n0.n_nationkey OR n5.n_regionkey = n0.n_regionkey
  )
  AND n0.n_regionkey IN (
    SELECT
      n6.n_regionkey
    FROM nation AS n6
    WHERE
      n6.n_nationkey = n0.n_nationkey OR n6.n_regionkey = n0.n_regionkey
  )
  AND n0.n_regionkey IN (
    SELECT
      n7.n_regionkey
    FROM nation AS n7
    WHERE
      n7.n_nationkey = n0.n_nationkey OR n7.n_regionkey = n0.n_regionkey
  )
  AND n0.n_regionkey IN (
    SELECT
      n8.n_regionkey
    FROM nation AS n8
    WHERE
      n8.n_nationkey = n0.n_nationkey OR n8.n_regionkey = n0.n_regionkey
  )
  AND n0.n_regionkey IN (
    SELECT
      n9.n_regionkey
    FROM nation AS n9
    WHERE
      n9.n_nationkey = n0.n_nationkey OR n9.n_regionkey = n0.n_regionkey
  )
  AND n0.n_regionkey IN (
    SELECT
      n10.n_regionkey
    FROM nation AS n10
    WHERE
      n10.n_nationkey = n0.n_nationkey OR n10.n_regionkey = n0.n_regionkey
  );
