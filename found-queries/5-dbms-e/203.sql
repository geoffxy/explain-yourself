WITH a AS (
  SELECT
    n_nationkey AS v
  FROM nation
), b AS (
  SELECT
    v
  FROM a
  EXCEPT
  SELECT
    v
  FROM a
), c AS (
  SELECT
    v
  FROM b
  UNION ALL
  SELECT
    v
  FROM b
), d AS (
  SELECT
    v
  FROM c
  UNION ALL
  SELECT
    v
  FROM c
), e AS (
  SELECT
    v
  FROM d
  UNION ALL
  SELECT
    v
  FROM d
), f AS (
  SELECT
    v
  FROM e
  UNION ALL
  SELECT
    v
  FROM e
), g AS (
  SELECT
    v
  FROM f
  UNION ALL
  SELECT
    v
  FROM f
), h AS (
  SELECT
    v
  FROM g
  UNION ALL
  SELECT
    v
  FROM g
), i AS (
  SELECT
    v
  FROM h
  UNION ALL
  SELECT
    v
  FROM h
), j AS (
  SELECT
    v
  FROM i
  UNION ALL
  SELECT
    v
  FROM i
), k AS (
  SELECT
    v
  FROM j
  UNION ALL
  SELECT
    v
  FROM j
), l AS (
  SELECT
    v
  FROM k
  UNION ALL
  SELECT
    v
  FROM k
), m AS (
  SELECT
    v
  FROM l
  UNION ALL
  SELECT
    v
  FROM l
), n AS (
  SELECT
    v
  FROM m
  UNION ALL
  SELECT
    v
  FROM m
), o AS (
  SELECT
    v
  FROM n
  UNION ALL
  SELECT
    v
  FROM n
), p AS (
  SELECT
    v
  FROM o
  UNION ALL
  SELECT
    v
  FROM o
), q AS (
  SELECT
    v
  FROM p
  UNION ALL
  SELECT
    v
  FROM p
), r AS (
  SELECT
    v
  FROM q
  UNION ALL
  SELECT
    v
  FROM q
), s AS (
  SELECT
    v
  FROM r
  UNION ALL
  SELECT
    v
  FROM r
), t AS (
  SELECT
    v
  FROM s
  UNION ALL
  SELECT
    v
  FROM s
), u AS (
  SELECT
    v
  FROM t
  UNION ALL
  SELECT
    v
  FROM t
), vv AS (
  SELECT
    v
  FROM u
  UNION ALL
  SELECT
    v
  FROM u
), w AS (
  SELECT
    v
  FROM vv
  UNION ALL
  SELECT
    v
  FROM vv
), x AS (
  SELECT
    v
  FROM w
  UNION ALL
  SELECT
    v
  FROM w
), y AS (
  SELECT
    v
  FROM x
  UNION ALL
  SELECT
    v
  FROM x
), z AS (
  SELECT
    v
  FROM y
  UNION ALL
  SELECT
    v
  FROM y
), aa AS (
  SELECT
    v
  FROM z
  UNION ALL
  SELECT
    v
  FROM z
), ab AS (
  SELECT
    v
  FROM aa
  UNION ALL
  SELECT
    v
  FROM aa
), ac AS (
  SELECT
    v
  FROM ab
  UNION ALL
  SELECT
    v
  FROM ab
), ad AS (
  SELECT
    v
  FROM ac
  UNION ALL
  SELECT
    v
  FROM ac
)
SELECT
  COUNT(*)
FROM ad;
