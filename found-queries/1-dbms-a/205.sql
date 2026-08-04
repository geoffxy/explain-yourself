SELECT
  COUNT(*)
FROM part AS p
WHERE
  CASE
    WHEN p_size < 5
    THEN p_partkey IN (
      SELECT
        ps_partkey
      FROM partsupp
      WHERE
        ps_supplycost < p_retailprice
    )
    WHEN p_size < 10
    THEN p_partkey IN (
      SELECT
        l_partkey
      FROM lineitem
      WHERE
        l_quantity < p_size
    )
    WHEN p_size < 15
    THEN p_partkey IN (
      SELECT
        ps_partkey
      FROM partsupp
      WHERE
        ps_availqty > p_size
    )
    WHEN p_size < 20
    THEN p_partkey IN (
      SELECT
        l_partkey
      FROM lineitem
      WHERE
        l_discount < p_retailprice / 100000
    )
    ELSE p_partkey IN (
      SELECT
        ps_partkey
      FROM partsupp
      WHERE
        ps_supplycost > p_retailprice
    )
  END;
