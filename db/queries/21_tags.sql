-- （２）タグ：N行。タグ名を取る。
-- 本テーブルからbook_idを取得。books_tagsからidを紐づけ、tagsテーブルとidを紐づけてタグ名を取得。

-- 入力: :book_id
-- 出力: tag_name

SELECT
  bt.book_id AS book_id,
  t.name AS tag_name

FROM books_tags bt
JOIN tags t
  ON t.id = bt.tag_id

-- Java前提　book_id
-- WHERE bt.book_id = :book_id

-- 動作確認用の固定値 b.id=1と2と3を指定
WHERE bt.book_id IN (1, 2, 3)

GROUP BY 
  bt.book_id,
  t.name

-- タグ名について、昇順でソート（検討の余地あり）
ORDER BY 
  t.name ASC;
