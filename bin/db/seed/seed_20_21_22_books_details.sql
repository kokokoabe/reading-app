-- 期待するデータ状態
-- book_id=1 が存在する
-- book_id=1 のタグが2件以上ある（例：SF, ミステリ）
-- book_id=1 のレビューが2件以上ある（例：user A, user B）
-- reviewの created_at / updated_at が適切に入っている（updated_at NULLの行も混ぜると良い）

-- (1)基本ケース：本1冊の情報に対し、タグ2件以上、レビュー情報2件以上
-- (2)レビューなしケース：本1冊の情報に対し、タグ2件以上、レビュー情報0件
-- (3)タグなしケース：本1冊の情報に対し、タグ0件、レビュー情報2件以上
-- (4)本なしケース：存在しないbook_idを指定。結果が0件を確認する。

-- Query2用データ

-- 前提：reset.sql（TRUNCATE ... RESTART IDENTITY）後に実行

-- authors (id(自動採番),name,created_at,updated_at)
INSERT INTO authors (name) VALUES
  ('筒井康隆'),
  ('東野圭吾'),
  ('村上春樹');

-- book_id=1: タグあり・レビューあり。時をかける少女、筒井康隆
-- book_id=2: タグあり・レビューなし。容疑者Xの献身、東野圭吾
-- book_id=3: タグなし・レビューあり。ノルウェイの森、村上春樹
INSERT INTO books (title, author_id, published_at) VALUES
  ('時をかける少女',   1, '1967-03-20'),
  ('容疑者Xの献身',     2, '2005-08-29'),
  ('ノルウェイの森',     3, '1987-09-04');

INSERT INTO users (users_name) VALUES
  ('ユーザ1'),
  ('ユーザ2'),
  ('ユーザ3');

INSERT INTO tags (name, created_at) VALUES
  ('SF', NOW()),         --tag_id=1
  ('ミステリ', NOW()),    --tag_id=2
  ('青春', NOW());        --tag_id=3

-- book_id=1 はタグ2件（SF/青春）：時をかける少女
-- book_id=2 はタグ1件（ミステリ）：容疑者Xの献身
-- book_id=3 はタグなし：ノルウェイの森
INSERT INTO books_tags (book_id, tag_id) VALUES
  (1, 1),
  (1, 3),
  (2, 2);

-- book_id=1 はレビュー2件以上
-- book_id=3 はレビュー2件以上
-- book_id=2 はレビューなし
INSERT INTO reviews (book_id, user_id, rating, comment) VALUES
  (1, 1, 5, '短い中にアイデアが詰まっていて、読み終わった後に余韻が残る。導入から一気に引き込まれた。'),
  (1, 2, 4, 'テンポが良くて読みやすい。ラストの感情の着地がきれいで、青春ものとしても強い。'),
  (3, 2, 3, '文章と空気感は魅力的。ただ、好みは分かれそうで展開は淡々と感じた。'),
  (3, 3, 4, '人物の距離感と喪失の描き方が印象的。読み進めるほど静かに効いてくるタイプ。');
