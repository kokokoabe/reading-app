# DB & Query2 固定仕様（reading-app_PJ）

## テーブル（固定）
- users
- authors
- books
- tags
- books_tags（books↔tags の多対多中間）
- reviews

## seed運用（固定）
- 繰り返し検証のため TRUNCATE ... RESTART IDENTITY を使い、IDを固定する

## seed内容（固定）
authors：
- 1=筒井康隆
- 2=東野圭吾
- 3=村上春樹

books：
- book_id=1『時をかける少女』author_id=1
- book_id=2『容疑者Xの献身』author_id=2
- book_id=3『ノルウェイの森』author_id=3

tags：
- 1=SF
- 2=ミステリ
- 3=青春

books_tags：
- book_id=1 → tag(SF), tag(青春)
- book_id=2 → tag(ミステリ), tag(SF)
- book_id=3 → なし

reviews：
- book_id=1：2件以上
- book_id=2：0件
- book_id=3：2件以上

## Query2（本詳細）方針：3本分割（固定）
理由：親1件＋子リスト複数（タグ・レビュー）を1クエリJOINすると直積で行が爆発し、重複除外が面倒になるため。

(1) 親1行：books + authors + 集計（avg_rating, review_count）
- reviewsはLEFT JOIN（レビュー0件でも親1行を返す）
- 出力：book_id, title, published_at, author_name, avg_rating, review_count

(2) タグN行：books_tags→tags
- 出力：tag_name
- WHERE bt.book_id = :book_id
- ORDER BY t.name ASC

(3) レビューM行：reviews→users
- 出力：user_name, rating, comment, displayed_at
- displayed_at：COALESCE(updated_at, created_at)
- ORDER BY displayed_at DESC, r.id DESC

## DB側テストケース（固定）
- TC-01：book_id=1（タグ2件、レビュー2件以上）
- TC-02：book_id=2（タグ2件、レビュー0件）
- TC-03：book_id=3（タグ0件、レビュー2件以上）
- TC-04：存在しないbook_id（0件）
