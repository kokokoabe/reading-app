-- （３）レビュー：M行。ユーザ名、評価、コメント、投稿日時、を取る。
-- ユーザとレビューをuser_idで紐づけ、ユーザ名
-- レビューテーブルから、評価、コメント、投稿日時。対象のbook_idにWHEREで条件指定。

SELECT
    r.book_id AS book_id,
    u.users_name AS users_name,
    r.rating AS rating,
    r.comment AS comment,
    COALESCE(r.created_at, r.updated_at) AS review_timestamp


FROM reviews r
-- ユーザ情報とレビューの紐づけ
JOIN users u
    ON u.id = r.user_id

-- 後からAPL側で渡されるbook_idをプレースホルダーで指定し、絞り込み。
-- ここでbook_idを指定しているので、booksテーブルの結合は不要
-- WHERE r.book_id = :book_id

-- 動作確認用の固定値 b.id=1と2と3を指定
WHERE r.book_id IN (1, 2, 3)


GROUP BY
    r.book_id,
    u.users_name,
    r.rating,
    r.comment,
    review_timestamp


-- 投稿日時について、降順でソート（新しい順）
ORDER BY
    review_timestamp DESC;

