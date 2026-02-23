-- books の一覧（全体俯瞰）

CREATE OR REPLACE VIEW v_books_overview AS
SELECT
  b.id            AS book_id,
  b.title         AS title,
  b.published_at  AS published_at,
  a.id            AS author_id,
  a.name          AS author_name,
  COALESCE(t.tags, ARRAY[]::text[]) AS tags,
  COALESCE(r.review_count, 0)       AS review_count,
  r.avg_rating                       AS avg_rating
FROM books b
JOIN authors a ON a.id = b.author_id
LEFT JOIN (
  SELECT
    bt.book_id,
    ARRAY_AGG(DISTINCT t.name ORDER BY t.name) AS tags
  FROM books_tags bt
  JOIN tags t ON t.id = bt.tag_id
  GROUP BY bt.book_id
) t ON t.book_id = b.id
LEFT JOIN (
  SELECT
    book_id,
    COUNT(*)::int                 AS review_count,
    AVG(rating)::numeric(3,2)     AS avg_rating
  FROM reviews
  GROUP BY book_id
) r ON r.book_id = b.id;
