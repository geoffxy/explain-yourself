WITH market AS (
  SELECT
    p_partkey AS partkey,
    EXTRACT(YEAR FROM o_orderdate) AS yr,
    n2.n_name AS nation,
    l_extendedprice * (
      1 - l_discount
    ) AS volume
  FROM part, supplier, lineitem, orders, customer, nation AS n1, nation AS n2, region
  WHERE
    p_partkey = l_partkey
    AND s_suppkey = l_suppkey
    AND l_orderkey = o_orderkey
    AND o_custkey = c_custkey
    AND c_nationkey = n1.n_nationkey
    AND n1.n_regionkey = r_regionkey
    AND r_name = 'AMERICA'
    AND s_nationkey = n2.n_nationkey
    AND p_type = 'ECONOMY ANODIZED STEEL'
), profit AS (
  SELECT
    p_partkey AS partkey,
    EXTRACT(YEAR FROM o_orderdate) AS yr,
    n_name AS nation,
    l_extendedprice * (
      1 - l_discount
    ) - ps_supplycost * l_quantity AS amount
  FROM part, supplier, lineitem, partsupp, orders, nation
  WHERE
    s_suppkey = l_suppkey
    AND ps_suppkey = l_suppkey
    AND ps_partkey = l_partkey
    AND p_partkey = l_partkey
    AND o_orderkey = l_orderkey
    AND s_nationkey = n_nationkey
    AND p_name LIKE '%green%'
)
SELECT
  m.yr,
  m.nation,
  SUM(m.volume),
  SUM(p.amount)
FROM market AS m
JOIN profit AS p
  ON m.partkey = p.partkey AND m.yr = p.yr AND m.nation = p.nation
GROUP BY
  m.yr,
  m.nation;
