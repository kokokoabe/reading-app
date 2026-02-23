-- 30_author_rating_ranking.sql
-- 目的: 著者別の平均評価ランキング（レビュー件数が少ない著者を除外）
-- 入力: :min_reviews（例: 3）
-- 出力: author_id, author_name, avg_rating, review_count

SELECT
  a.id   AS author_id,
  a.name AS author_name,
  AVG(r.rating) AS avg_rating,
  COUNT(r.id)   AS review_count
FROM authors a
JOIN books b
  ON b.author_id = a.id
JOIN reviews r
  ON r.book_id = b.id
GROUP BY
  a.id, a.name
HAVING
  COUNT(r.id) >= :min_reviews
ORDER BY
  avg_rating DESC,
  review_count DESC;

