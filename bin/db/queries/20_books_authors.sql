-- 本の詳細を確認するクエリ
-- （１）本・著者・レビューTB：タイトル、発売日、著者、平均評価(計算)、レビュー件数(計算)を取る。

SELECT 
    b.id AS book_id,
    b.title AS book_title,
    b.published_at AS book_published_at,
    a.name AS author_name,
    AVG(r.rating) AS avg_rating,
    COUNT(r.id) AS review_count

FROM books b
JOIN authors a
 ON b.author_id = a.id
LEFT JOIN reviews r -- レビューがない本も表示するためLEFT JOIN
 ON r.book_id = b.id

-- Java前提　book_id
WHERE b.id = :book_id

-- 動作確認用の固定値 b.id=1と2と3を指定
-- WHERE b.id IN (1, 2, 3)


GROUP BY 
    b.id, b.title, b.published_at, a.name

ORDER BY
    b.title ASC;