SELECT
  COUNT(*)
FROM part AS p
WHERE
  (
    p.p_retailprice > (
      SELECT
        AVG(p2.p_retailprice)
      FROM part AS p2
      WHERE
        p2.p_brand = p.p_brand
    )
    OR p.p_size > (
      SELECT
        AVG(p3.p_size)
      FROM part AS p3
      WHERE
        p3.p_type = p.p_type
    )
  )
  AND p.p_partkey IN (
    SELECT
      ps_partkey
    FROM partsupp
    WHERE
      ps_availqty > 100
  );
