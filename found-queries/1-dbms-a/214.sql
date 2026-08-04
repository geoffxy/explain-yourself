SELECT
  COUNT(*)
FROM orders AS o
WHERE
  EXISTS(
    SELECT
      1
    FROM lineitem AS l
    WHERE
      l.l_orderkey = o.o_orderkey
      AND (
        l.l_shipdate < o.o_orderdate
        OR l.l_commitdate < o.o_orderdate
        OR l.l_receiptdate < o.o_orderdate
        OR l.l_shipdate = o.o_orderdate
      )
      AND (
        l.l_shipdate > o.o_orderdate
        OR l.l_commitdate > o.o_orderdate
        OR l.l_receiptdate > o.o_orderdate
        OR l.l_commitdate = o.o_orderdate
      )
      AND (
        l.l_partkey = o.o_custkey
        OR l.l_suppkey = o.o_custkey
        OR l.l_linenumber = o.o_shippriority
        OR l.l_quantity = o.o_shippriority
      )
      AND (
        l.l_discount < o.o_totalprice
        OR l.l_tax < o.o_totalprice
        OR l.l_extendedprice = o.o_totalprice
        OR l.l_orderkey = o.o_custkey
      )
  );
