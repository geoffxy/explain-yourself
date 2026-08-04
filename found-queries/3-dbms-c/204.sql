SELECT
  COUNT(*)
FROM part p1
JOIN part p2
  ON (
    p1.p_size = p2.p_size OR p1.p_brand = p2.p_brand
  )
JOIN part p3
  ON (
    p2.p_size = p3.p_size OR p1.p_container = p3.p_container
  )
JOIN part p4
  ON (
    p3.p_size = p4.p_size OR p2.p_brand = p4.p_brand
  )
JOIN part p5
  ON (
    p4.p_size = p5.p_size OR p3.p_container = p5.p_container
  )
JOIN part p6
  ON (
    p5.p_size = p6.p_size OR p4.p_brand = p6.p_brand
  )
WHERE
  EXISTS(
    SELECT
      1
    FROM partsupp ps
    WHERE
      ps.ps_partkey = p1.p_partkey AND ps.ps_availqty > 9000
  )
  AND EXISTS(
    SELECT
      1
    FROM partsupp ps
    WHERE
      ps.ps_partkey = p2.p_partkey AND ps.ps_supplycost < 10
  )
  AND EXISTS(
    SELECT
      1
    FROM partsupp ps
    WHERE
      ps.ps_partkey = p3.p_partkey
      AND ps.ps_suppkey IN (
        SELECT
          s_suppkey
        FROM supplier
        WHERE
          s_acctbal > 0
      )
  )
  AND EXISTS(
    SELECT
      1
    FROM partsupp ps
    WHERE
      ps.ps_partkey = p4.p_partkey AND ps.ps_availqty BETWEEN 100 AND 200
  )
  AND EXISTS(
    SELECT
      1
    FROM partsupp ps
    WHERE
      ps.ps_partkey = p5.p_partkey
      AND ps.ps_suppkey IN (
        SELECT
          s_suppkey
        FROM supplier
        WHERE
          s_nationkey = 1
      )
  );
