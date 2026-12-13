SELECT
  (
    SELECT
      AVG(l_quantity)
    FROM lineitem AS l
    WHERE
      l.l_partkey = p.p_partkey
  ),
  (
    SELECT
      AVG(l_extendedprice)
    FROM lineitem AS l
    WHERE
      l.l_partkey = p.p_partkey
  ),
  (
    SELECT
      AVG(l_discount)
    FROM lineitem AS l
    WHERE
      l.l_partkey = p.p_partkey
  ),
  (
    SELECT
      COUNT(*)
    FROM lineitem AS l
    WHERE
      l.l_partkey = p.p_partkey
  ),
  (
    SELECT
      MAX(l_shipdate)
    FROM lineitem AS l
    WHERE
      l.l_partkey = p.p_partkey
  ),
  (
    SELECT
      MIN(l_receiptdate)
    FROM lineitem AS l
    WHERE
      l.l_partkey = p.p_partkey
  ),
  (
    SELECT
      AVG(l_quantity)
    FROM lineitem AS l
    WHERE
      l.l_suppkey = p.p_size
  ),
  (
    SELECT
      AVG(l_extendedprice)
    FROM lineitem AS l
    WHERE
      l.l_suppkey = p.p_size
  ),
  (
    SELECT
      AVG(l_discount)
    FROM lineitem AS l
    WHERE
      l.l_suppkey = p.p_size
  ),
  (
    SELECT
      COUNT(*)
    FROM lineitem AS l
    WHERE
      l.l_suppkey = p.p_size
  ),
  (
    SELECT
      MAX(l_shipdate)
    FROM lineitem AS l
    WHERE
      l.l_suppkey = p.p_size
  ),
  (
    SELECT
      MIN(l_receiptdate)
    FROM lineitem AS l
    WHERE
      l.l_suppkey = p.p_size
  ),
  (
    SELECT
      AVG(l_quantity)
    FROM lineitem AS l
    WHERE
      l.l_orderkey = p.p_partkey
  ),
  (
    SELECT
      AVG(l_extendedprice)
    FROM lineitem AS l
    WHERE
      l.l_orderkey = p.p_partkey
  ),
  (
    SELECT
      AVG(l_discount)
    FROM lineitem AS l
    WHERE
      l.l_orderkey = p.p_partkey
  ),
  (
    SELECT
      COUNT(*)
    FROM lineitem AS l
    WHERE
      l.l_orderkey = p.p_partkey
  ),
  (
    SELECT
      MAX(l_shipdate)
    FROM lineitem AS l
    WHERE
      l.l_orderkey = p.p_partkey
  ),
  (
    SELECT
      MIN(l_receiptdate)
    FROM lineitem AS l
    WHERE
      l.l_orderkey = p.p_partkey
  )
FROM part AS p
WHERE
  p.p_size = 1;
