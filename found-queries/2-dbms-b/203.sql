WITH t0(n) AS (
  SELECT
    n_nationkey
  FROM nation
), t1(n) AS (
  SELECT
    n
  FROM t0
  UNION ALL
  SELECT
    n
  FROM t0
), t2(n) AS (
  SELECT
    n
  FROM t1
  UNION ALL
  SELECT
    n
  FROM t1
), t3(n) AS (
  SELECT
    n
  FROM t2
  UNION ALL
  SELECT
    n
  FROM t2
), t4(n) AS (
  SELECT
    n
  FROM t3
  UNION ALL
  SELECT
    n
  FROM t3
), t5(n) AS (
  SELECT
    n
  FROM t4
  UNION ALL
  SELECT
    n
  FROM t4
), t6(n) AS (
  SELECT
    n
  FROM t5
  UNION ALL
  SELECT
    n
  FROM t5
), t7(n) AS (
  SELECT
    n
  FROM t6
  UNION ALL
  SELECT
    n
  FROM t6
), t8(n) AS (
  SELECT
    n
  FROM t7
  UNION ALL
  SELECT
    n
  FROM t7
), t9(n) AS (
  SELECT
    n
  FROM t8
  UNION ALL
  SELECT
    n
  FROM t8
), t10(n) AS (
  SELECT
    n
  FROM t9
  UNION ALL
  SELECT
    n
  FROM t9
), t11(n) AS (
  SELECT
    n
  FROM t10
  UNION ALL
  SELECT
    n
  FROM t10
), t12(n) AS (
  SELECT
    n
  FROM t11
  UNION ALL
  SELECT
    n
  FROM t11
), t13(n) AS (
  SELECT
    n
  FROM t12
  UNION ALL
  SELECT
    n
  FROM t12
), t14(n) AS (
  SELECT
    n
  FROM t13
  UNION ALL
  SELECT
    n
  FROM t13
), t15(n) AS (
  SELECT
    n
  FROM t14
  UNION ALL
  SELECT
    n
  FROM t14
), t16(n) AS (
  SELECT
    n
  FROM t15
  UNION ALL
  SELECT
    n
  FROM t15
), t17(n) AS (
  SELECT
    n
  FROM t16
  UNION ALL
  SELECT
    n
  FROM t16
), t18(n) AS (
  SELECT
    n
  FROM t17
  UNION ALL
  SELECT
    n
  FROM t17
), t19(n) AS (
  SELECT
    n
  FROM t18
  UNION ALL
  SELECT
    n
  FROM t18
), t20(n) AS (
  SELECT
    n
  FROM t19
  UNION ALL
  SELECT
    n
  FROM t19
), t21(n) AS (
  SELECT
    n
  FROM t20
  UNION ALL
  SELECT
    n
  FROM t20
), t22(n) AS (
  SELECT
    n
  FROM t21
  UNION ALL
  SELECT
    n
  FROM t21
), t23(n) AS (
  SELECT
    n
  FROM t22
  UNION ALL
  SELECT
    n
  FROM t22
), t24(n) AS (
  SELECT
    n
  FROM t23
  UNION ALL
  SELECT
    n
  FROM t23
), t25(n) AS (
  SELECT
    n
  FROM t24
  UNION ALL
  SELECT
    n
  FROM t24
), t26(n) AS (
  SELECT
    n
  FROM t25
  UNION ALL
  SELECT
    n
  FROM t25
), t27(n) AS (
  SELECT
    n
  FROM t26
  UNION ALL
  SELECT
    n
  FROM t26
), t28(n) AS (
  SELECT
    n
  FROM t27
  UNION ALL
  SELECT
    n
  FROM t27
), t29(n) AS (
  SELECT
    n
  FROM t28
  UNION ALL
  SELECT
    n
  FROM t28
), t30(n) AS (
  SELECT
    n
  FROM t29
  UNION ALL
  SELECT
    n
  FROM t29
)
SELECT
  COUNT(*)
FROM t30
WHERE
  n < 10;
