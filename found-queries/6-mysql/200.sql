SELECT
  COUNT(*)
FROM orders AS o
WHERE
  EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey AND l.l_shipdate < '1995-01-01'
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey AND l.l_shipdate >= '1995-01-01'
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey AND l.l_commitdate < '1995-01-01'
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey AND l.l_commitdate >= '1995-01-01'
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey AND l.l_receiptdate < '1995-01-01'
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey AND l.l_receiptdate >= '1995-01-01'
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_discount < 0.05 AND l.l_orderkey = o.o_orderkey
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_discount >= 0.05 AND l.l_orderkey = o.o_orderkey
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_quantity < 25 AND l.l_orderkey = o.o_orderkey
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_quantity >= 25 AND l.l_orderkey = o.o_orderkey
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_shipmode = 'AIR' AND l.l_orderkey = o.o_orderkey
  )
  AND EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_shipmode = 'RAIL' AND l.l_orderkey = o.o_orderkey
  );
