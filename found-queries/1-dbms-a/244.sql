WITH a AS (
  SELECT
    l_orderkey,
    l_partkey,
    l_quantity
  FROM lineitem
  WHERE
    l_quantity < 10
), b AS (
  SELECT
    *
  FROM a
  WHERE
    l_partkey = (
      SELECT
        MIN(l_partkey)
      FROM a
      WHERE
        l_orderkey = a.l_orderkey
    )
), c AS (
  SELECT
    *
  FROM b
  WHERE
    l_partkey = (
      SELECT
        MIN(l_partkey)
      FROM b
      WHERE
        l_orderkey = b.l_orderkey
    )
), d AS (
  SELECT
    *
  FROM c
  WHERE
    l_partkey = (
      SELECT
        MIN(l_partkey)
      FROM c
      WHERE
        l_orderkey = c.l_orderkey
    )
)
SELECT
  COUNT(*)
FROM d;
