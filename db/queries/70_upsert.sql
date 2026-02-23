-- book_id=1 の書籍に対する2026-01-24の日次集計データを挿入または更新
INSERT INTO daily_book_stats (target_date, book_id, review_count, avg_rating, updated_at)
VALUES ('2026-01-24', 1, 100, 2.20, now())
ON CONFLICT (target_date, book_id)
DO UPDATE SET
  review_count = EXCLUDED.review_count,
  avg_rating   = EXCLUDED.avg_rating,
  updated_at   = now();

