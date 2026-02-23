-- 集計クエリ: 書籍ごとのレビュー数と平均評価を計算
SELECT
  r.book_id,
  COUNT(*) AS review_count,
  AVG(r.rating)::numeric(4,2) AS avg_rating
FROM reviews r
GROUP BY r.book_id
ORDER BY r.book_id;
