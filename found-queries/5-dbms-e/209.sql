SELECT
  *
FROM lineitem AS l
WHERE
  (
    (l_partkey, l_suppkey) IN (
      SELECT
        ps_partkey,
        ps_suppkey
      FROM partsupp
      WHERE
        ps_availqty > l_linenumber
    )
    AND l_quantity > 10
  )
  OR (
    (l_orderkey, l_linenumber) IN (
      SELECT
        l2.l_orderkey,
        l2.l_linenumber
      FROM lineitem AS l2
      WHERE
        l2.l_shipdate < l.l_shipdate
    )
    AND l_discount < 0.05
  )
  OR (
    l_partkey IN (
      SELECT
        p_partkey
      FROM part
      WHERE
        p_size = l_linenumber
    )
    AND l_tax > 0.02
  )
  OR (
    l_suppkey IN (
      SELECT
        s_suppkey
      FROM supplier
      WHERE
        s_acctbal > l_extendedprice / 1000
    )
    AND l_returnflag = 'R'
  )
EXCEPT
SELECT
  *
FROM lineitem AS l
WHERE
  (
    (l_partkey, l_suppkey) IN (
      SELECT
        ps_partkey,
        ps_suppkey
      FROM partsupp
      WHERE
        ps_availqty > l_linenumber
    )
    AND l_quantity > 10
  )
  OR (
    (l_orderkey, l_linenumber) IN (
      SELECT
        l2.l_orderkey,
        l2.l_linenumber
      FROM lineitem AS l2
      WHERE
        l2.l_shipdate < l.l_shipdate
    )
    AND l_discount < 0.05
  )
  OR (
    l_partkey IN (
      SELECT
        p_partkey
      FROM part
      WHERE
        p_size = l_linenumber
    )
    AND l_tax > 0.02
  )
  OR (
    l_suppkey IN (
      SELECT
        s_suppkey
      FROM supplier
      WHERE
        s_acctbal > l_extendedprice / 1000
    )
    AND l_returnflag = 'R'
  );
