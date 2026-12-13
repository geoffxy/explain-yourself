SELECT
  LENGTH(
    TRANSLATE(
      TRANSLATE(
        REPEAT('abcdefghijklmnopqrstuvwxyz', 10000000),
        'abcdefghijklmnopqrstuvwxyz',
        'zyxwvutsrqponmlkjihgfedcba'
      ),
      'abcdefghijklmnopqrstuvwxyz',
      'zyxwvutsrqponmlkjihgfedcba'
    )
  );
