--  クエリ1用）サンプルデータ投入　authorsを2件
INSERT INTO authors (name) VALUES
('author_test1'),
('author_test2');

--  クエリ1用）サンプルデータ投入　booksを2件
INSERT INTO books (title, author_id) VALUES
('book_test1', 1),
('book_test2', 2);

-- クエリ1用）サンプルデータ投入　※usersを2件 reviewsテーブルで外部参照制約があるためuser id必要
INSERT INTO users (users_name) VALUES
('user_test1'),
('user_test2');

--  クエリ1用）サンプルデータ投入　reviewsを4件
INSERT INTO reviews (book_id, user_id, rating, comment) VALUES
-- コメントは日本語で。本二冊に対し二人がレビューを投稿した想定
(1, 1, 5, '素晴らしい本でした。'),
(1, 2, 4, 'とても面白かったです。'),
(2, 1, 3, '普通の本でした。'),
(2, 2, 2, 'あまり良くなかったです。');




