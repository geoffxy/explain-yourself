SELECT COUNT(*)
FROM nation n1
JOIN nation n2 ON n1.n_regionkey = n2.n_regionkey
JOIN nation n3 ON n2.n_regionkey = n3.n_regionkey
JOIN nation n4 ON n3.n_regionkey = n4.n_regionkey
JOIN nation n5 ON n4.n_regionkey = n5.n_regionkey
JOIN nation n6 ON n5.n_regionkey = n6.n_regionkey
JOIN nation n7 ON n6.n_regionkey = n7.n_regionkey
JOIN supplier s1 ON s1.s_nationkey IN (n1.n_nationkey, n2.n_nationkey, n3.n_nationkey, n4.n_nationkey)
JOIN supplier s2 ON s2.s_nationkey IN (n4.n_nationkey, n5.n_nationkey, n6.n_nationkey, n7.n_nationkey)
JOIN customer c1 ON c1.c_nationkey IN (n1.n_nationkey, n3.n_nationkey, n5.n_nationkey, n7.n_nationkey)
JOIN customer c2 ON c2.c_nationkey IN (n2.n_nationkey, n4.n_nationkey, n6.n_nationkey)
WHERE (
    s1.s_suppkey = c1.c_custkey OR s1.s_suppkey = c2.c_custkey OR
    s2.s_suppkey = c1.c_custkey OR s2.s_suppkey = c2.c_custkey OR
    s1.s_suppkey + s2.s_suppkey = c1.c_custkey + c2.c_custkey OR
    s1.s_suppkey * 2 = c1.c_custkey + 1
)
AND (
    n1.n_nationkey <> n2.n_nationkey OR n2.n_nationkey <> n3.n_nationkey OR
    n3.n_nationkey <> n4.n_nationkey OR n4.n_nationkey <> n5.n_nationkey OR
    n5.n_nationkey <> n6.n_nationkey OR n6.n_nationkey <> n7.n_nationkey
)
AND (
    c1.c_custkey < c2.c_custkey OR s1.s_suppkey < s2.s_suppkey OR n1.n_name < n7.n_name OR c1.c_acctbal < c2.c_acctbal
);
