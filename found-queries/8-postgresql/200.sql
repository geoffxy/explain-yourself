SELECT
  COUNT(*)
FROM lineitem
WHERE
  l_comment IN (
    LEFT(REGEXP_REPLACE(REPEAT('a', 100000000), 'a', 'b', 'g'), 1),
    LEFT(REGEXP_REPLACE(REPEAT('c', 100000000), 'c', 'd', 'g'), 1),
    LEFT(REGEXP_REPLACE(REPEAT('e', 100000000), 'e', 'f', 'g'), 1),
    LEFT(REGEXP_REPLACE(REPEAT('g', 100000000), 'g', 'h', 'g'), 1),
    LEFT(REGEXP_REPLACE(REPEAT('i', 100000000), 'i', 'j', 'g'), 1)
  );
