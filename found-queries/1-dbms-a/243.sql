WITH y0(k) AS (
  SELECT
    n_nationkey
  FROM nation
  WHERE
    n_nationkey >= 0
), y1(k) AS (
  (
    SELECT
      k
    FROM y0
  )
  EXCEPT
  (
    SELECT
      k
    FROM y0
    WHERE
      k < 0
  )
), y2(k) AS (
  (
    SELECT
      k
    FROM y1
  )
  UNION
  (
    SELECT
      k
    FROM y1
  )
), y3(k) AS (
  (
    SELECT
      k
    FROM y2
  )
  EXCEPT
  (
    SELECT
      k
    FROM y2
    WHERE
      k < 0
  )
), y4(k) AS (
  (
    SELECT
      k
    FROM y3
  )
  UNION
  (
    SELECT
      k
    FROM y3
  )
), y5(k) AS (
  (
    SELECT
      k
    FROM y4
  )
  EXCEPT
  (
    SELECT
      k
    FROM y4
    WHERE
      k < 0
  )
), y6(k) AS (
  (
    SELECT
      k
    FROM y5
  )
  UNION
  (
    SELECT
      k
    FROM y5
  )
), y7(k) AS (
  (
    SELECT
      k
    FROM y6
  )
  EXCEPT
  (
    SELECT
      k
    FROM y6
    WHERE
      k < 0
  )
), y8(k) AS (
  (
    SELECT
      k
    FROM y7
  )
  UNION
  (
    SELECT
      k
    FROM y7
  )
), y9(k) AS (
  (
    SELECT
      k
    FROM y8
  )
  EXCEPT
  (
    SELECT
      k
    FROM y8
    WHERE
      k < 0
  )
), y10(k) AS (
  (
    SELECT
      k
    FROM y9
  )
  UNION
  (
    SELECT
      k
    FROM y9
  )
)
SELECT
  COUNT(*)
FROM y10;
