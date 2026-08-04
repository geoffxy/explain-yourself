WITH q AS (
  SELECT
    l.l_orderkey,
    l.l_partkey,
    l.l_suppkey,
    p.p_size,
    s.s_nationkey,
    ps.ps_supplycost
  FROM lineitem AS l
  JOIN partsupp AS ps
    ON ps.ps_partkey = l.l_partkey AND ps.ps_suppkey = l.l_suppkey
  JOIN supplier AS s
    ON s.s_suppkey = ps.ps_suppkey
  JOIN part AS p
    ON p.p_partkey = ps.ps_partkey
)
SELECT
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 1 AND y.s_nationkey = 1
  ) AS a1,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 2 AND y.s_nationkey = 2
  ) AS a2,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 3 AND y.s_nationkey = 3
  ) AS a3,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 4 AND y.s_nationkey = 4
  ) AS a4,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 5 AND y.s_nationkey = 5
  ) AS a5,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 6 AND y.s_nationkey = 6
  ) AS a6,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 7 AND y.s_nationkey = 7
  ) AS a7,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 8 AND y.s_nationkey = 8
  ) AS a8,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 9 AND y.s_nationkey = 9
  ) AS a9,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 10 AND y.s_nationkey = 10
  ) AS a10,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 11 AND y.s_nationkey = 11
  ) AS a11,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 12 AND y.s_nationkey = 12
  ) AS a12,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 13 AND y.s_nationkey = 13
  ) AS a13,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 14 AND y.s_nationkey = 14
  ) AS a14,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 15 AND y.s_nationkey = 15
  ) AS a15,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 16 AND y.s_nationkey = 16
  ) AS a16,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 17 AND y.s_nationkey = 17
  ) AS a17,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 18 AND y.s_nationkey = 18
  ) AS a18,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 19 AND y.s_nationkey = 19
  ) AS a19,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 20 AND y.s_nationkey = 20
  ) AS a20,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 21 AND y.s_nationkey = 21
  ) AS a21,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 22 AND y.s_nationkey = 22
  ) AS a22,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 23 AND y.s_nationkey = 23
  ) AS a23,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 24 AND y.s_nationkey = 24
  ) AS a24,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 25 AND y.s_nationkey = 0
  ) AS a25,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 26 AND y.s_nationkey = 1
  ) AS a26,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 27 AND y.s_nationkey = 2
  ) AS a27,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 28 AND y.s_nationkey = 3
  ) AS a28,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 29 AND y.s_nationkey = 4
  ) AS a29,
  (
    SELECT
      COUNT(*)
    FROM q AS x
    JOIN q AS y
      ON y.l_orderkey = x.l_orderkey AND y.l_partkey = x.l_partkey
    WHERE
      x.l_orderkey = o.o_orderkey AND x.p_size = 30 AND y.s_nationkey = 5
  ) AS a30
FROM orders AS o FETCH FIRST 1 ROWS ONLY;
