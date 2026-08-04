SELECT
  MAX(cnt)
FROM (
  SELECT
    COUNT(*) AS cnt
  FROM lineitem
  GROUP BY
    GROUPING SETS (
      (
        l_returnflag
      ),
      (
        l_linestatus
      ),
      (
        l_shipmode
      ),
      (
        l_shipinstruct
      ),
      (
        l_suppkey
      ),
      (
        l_partkey
      ),
      (
        l_linenumber
      ),
      (
        l_quantity
      )
    ),
    GROUPING SETS (
      (
        l_discount
      ),
      (
        l_tax
      ),
      (
        l_shipdate
      ),
      (
        l_commitdate
      ),
      (
        l_receiptdate
      ),
      (
        l_extendedprice
      ),
      (
        l_orderkey
      ),
      (
        l_partkey + 0
      )
    ),
    GROUPING SETS (
      (
        l_suppkey + 0
      ),
      (
        l_quantity + 0
      ),
      (
        l_discount + 0
      ),
      (
        l_tax + 0
      ),
      (
        l_orderkey + 0
      ),
      (
        l_partkey * 1
      ),
      (
        l_suppkey * 1
      ),
      (
        l_linenumber + 0
      )
    ),
    GROUPING SETS (
      (
        l_shipdate + 0
      ),
      (
        l_commitdate + 0
      ),
      (
        l_receiptdate + 0
      ),
      (
        l_extendedprice + 0
      ),
      (
        l_quantity * 1
      ),
      (
        l_discount * 1
      ),
      (
        l_tax * 1
      ),
      (
        l_partkey + l_suppkey
      )
    )
) AS g;
