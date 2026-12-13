SELECT
  COUNT(*)
FROM lineitem AS a
NATURAL JOIN lineitem AS b
NATURAL JOIN lineitem AS c
NATURAL JOIN lineitem AS d;
