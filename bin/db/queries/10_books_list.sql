-- 本一覧を示すクエリ
-- 本について、タイトル名、著者名・平均評価・レビュー件数を出力
SELECT
  b.id    AS book_id,
  b.title AS title,
  a.name  AS author_name,
  AVG(r.rating) AS avg_rating,
  COUNT(r.id)   AS review_count

FROM books b
JOIN authors a
  ON a.id = b.author_id
LEFT JOIN reviews r
-- レビューがない本も表示するためLEFT JOIN
  ON r.book_id = b.id

-- 集計関数（AVGやCOUNT）以外でSELECTに書いた項目は、すべてGROUP BYにも書かなければならない
GROUP BY
  b.id, b.title, a.name 

ORDER BY
  b.title ASC;