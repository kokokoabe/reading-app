-- スキーマ定義は変えずに、中身だけリセットする。
TRUNCATE TABLE
  reviews,
  books_tags,
  books,
  tags,
  authors,
  users
RESTART IDENTITY
CASCADE;
