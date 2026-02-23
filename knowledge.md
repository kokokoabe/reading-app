<!-- AI Agent Instruction:
このファイルを更新する際は以下のルールに従ってください：

1. 新しいQ&Aは末尾に連番（Qxx）で追加する。
2. フォーマットは既存の項目（### Qx. ... **A.** ...）に合わせる。
3. 「概要」「基本形（文法に関わる場合）」「具体例」を1個ずつセットで書く。（###概要　####基本形のように）
4. 後から見返したときに分かりやすいよう、できる限り簡潔で短い記載かつ分かりやすい説明にする。
5. マークダウン形式の記載にこだわらず、人間が見たときに見やすい形式の記載をする。
-->
// 更新ルール
・Qxx のように項番を振り、後からこの資料を見返した際理解しやすい記載にする。




# Q1. `varchar` ってなに？
**A.** 可変長文字列（Variable Character）格納する文字数に応じて容量が変わるため効率的。
名前やメールアドレスなど、長さが不定の短いテキストに使用する。
varchar(n)やTEXT型で無制限








# Q3. 代表的なデータ型について

代表例（よく出るものだけ）：

データ型
- **INT**：整数（ID、個数）
- **VARCHAR(n)**：短い文字列（名前、メアド）
- **TEXT**：長文（本文、コメント）
- **BOOLEAN**：真偽値（フラグ）
- **TIMESTAMP**：日時（作成日時）

オプション（制約）
- **PRIMARY KEY**：主キー（重複不可・必須）
- **NOT NULL**：NULL を許可しない
- **AUTO_INCREMENT**：自動連番
- **UNIQUE**：重複禁止







# Q4：TIMESTAMP型とは
A：日付と時刻の両方を保存するデータ型です。

DATE	日付のみ	2025-11-23
TIMESTAMP	日付 + 時刻	2025-11-23 14:30:45








# Q5. `BIGSERIAL` と `DECIMAL`や`BIGINT` の違いと使い分けは？
**A.** 用途が明確に異なります。IDには `BIGSERIAL`、金額計算には `DECIMAL` を使います。

違い（ざっくり）：
- **BIGSERIAL**：自動連番の整数（内部は bigint） → **ID（主キー）** に使う
- **DECIMAL (NUMERIC)**：小数を誤差なく扱う型 → **金額・重量** などに使う

具体例：
- ID：`id bigserial primary key`
- 金額：`price decimal(10,2)`

注意点：
- **ID に `DECIMAL` は使わない**（IDは `BIGSERIAL`、金額は `DECIMAL`）









# Q6. `BIGSERIAL` ではなく `BIGINT` を使うパターンは？
**A.** 「IDを新しく作る」のではなく「既にあるIDを参照するだけ」の列で使う。代表的なのは外部キーや中間テーブルのID列。

考え方：
- `BIGSERIAL` = 「IDを生み出すカラム」（新規レコードごとに自動採番したいとき）
- `BIGINT`   = 「IDを入れておくカラム」（どこかで発番されたIDをそのまま持ちたいとき）

| 主キー（IDを生む側） | `BIGSERIAL` | 新しいIDを自動発番する |
| 外部キー・中間テーブル（IDを参照する側） | `BIGINT` | 既にあるIDをそのまま入れる |







# Q7. 外部キー制約（FOREIGN KEY）の概要
**A.** 「この列には、必ずあのテーブルのIDだけを入れてね」というDBへの制約。
`外部キーは「自動入力」ではなく「参照先が存在するか」の整合性チェック（ルールの強制）`
データの更新や削除により、うっかり外部キーのデータを変されることを防止できる

### 基本の形
CONSTRAINT 制約変数名(fk_テーブル名_カラム名)
	FOREIGN KEY (このテーブルのカラム名) REFERENCES 親テーブル名(親テーブルの主キー列);

### 具体例
CONSTRAINT fk_book_tags_book          -- 制約名（任意だが付けるのが基本）
  FOREIGN KEY (book_id)               -- 子テーブルの外部キー列（参照する側）
  REFERENCES books(id);               -- 親テーブル(books)の参照先キー列(id: PK/UNIQUEである必要)







# Q8. 中間テーブルは、なぜ必要？
**A.** 中間テーブルは、[関係（つながり）をデータとして扱う]ための基本手段。
多対多のテーブルでは基本的に中間テーブルが必要になる。
多対多となる2つのテーブル同士を中間テーブルを用いずに、外部参照すると
空のカラムが存在する（Multi Column Attribute）よくない設計のテーブルとなってしまう。

**「つながり」自体に情報（属性）** を持たせたい
- いつ紐づいたか、順序、役割、状態、作成者、メモ など
- AやBの列に、相手の情報（特に文字列）を無理やり持たせると、重複・更新漏れ・表現限界が起きやすい。

## 具体例
[ダメな例]
books に tag_id を複数持たせる（上限が決まってしまう）
CREATE TABLE books (
  id BIGSERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  tag_id_1 BIGINT,
  tag_id_2 BIGINT,
  tag_id_3 BIGINT
);

### 基本形
・多対多の関係性があるテーブルの間に設置
・接続する2テーブルの外部キーをもつ
・命名は〇〇〇__〇〇〇s　(基本的にはアルファベット順)もしくは新しく命名






# Q9. 日付系の項目は、どのような基準で型を決めるか
**A.** ゴールは「その列が表す意味（粒度）をブレさせない」こと。
日付だけなら `DATE`、時刻も必要なら `TIMESTAMP`、世界共通の“瞬間”として残すなら `TIMESTAMPTZ` を使う。






# Q10. 外部参照しているidをSERIALでなくINTにしなければいけない理由
**A** 外部参照しているIDは参照先のIDを写す役割。
そのため、自動採番されてしまうと、参照先のIDを入れることができなくなってしまう。（上書きはされない）







# Q11. LEFT JOIN とは
**A.** 左側のテーブル（FROM句）の全データを残し、右側のテーブル（JOIN句）に一致するデータがあれば結合する。一致しない場合はNULLが入る。

## 概要
「データが存在しない場合でも、左側のリストは消さずに表示したい」ときに使う。
（例：レビューが0件の本も、本の一覧には表示したい場合）

## 比較
- **INNER JOIN**: 両方にデータがある行だけ残る（レビューがない本は消える）。
- **LEFT JOIN**: 左側はすべて残る（レビューがない本も残る）。






# Q12. `ORDER BY` と `ASC` とは？
**A.** 取得したデータを特定の順序で並べ替えるための命令。

## 概要
- **ORDER BY**: 並べ替えの基準となる列を指定する。
- **ASC**: 昇順（小さい順、A→Z、あ→ん）で並べる。デフォルトの設定。
- **DESC**: 降順（大きい順、Z→A、ん→あ）で並べる。

## 具体例
```sql
-- 本のタイトルを五十音順（昇順）で並べる
SELECT * FROM books ORDER BY title ASC;
```



### Q13 DEFAULT VALUEでのデータの投入（INSERT）
`INSERT INTO users DEFAULT VALUES`
などでテストデータを投入すると、テーブルのデフォルト定義で1行INSERTされる。DEFAULT定義がない列はNULLでデータが入るが、`NOT  NULL`制約があるとエラーになる。

- `DEFAULT` 指定がある列 → その値が入る（例：`now()` など）
- `SERIAL/BIGSERIAL/IDENTITY` → 自動採番される
- `DEFAULT` が無い列 → `NULL`（ただし `NOT NULL` なら投入失敗）




# Q14. `TRUNCATE` に `RESTART IDENTITY` を付ける理由は？
**A.** ゴールは「テーブルを空にした後、IDの自動採番も1からに戻す」こと。
`TRUNCATE` は行を消すだけで採番（シーケンス）状態は戻らないため、`RESTART IDENTITY` を付けないと次のIDが `3` など続きの番号になる。
※ちなみにCASCADEは、削除対象テーブルに外部参照があれば、数珠つなぎの外部参照先テーブルも削除する。

### 基本形
```sql
"型"：TRUNCATE TABLE [対象のテーブル名リスト] [オプション1] [オプション2];
"具体例"：TRUNCATE TABLE テーブル名 RESTART IDENTITY CASCADE;
```






# Q15. SQLで1対多を複数JOINするときにクエリを分ける理由は？
**A.** 
ゴールは「欲しいデータ構造（重複なしのリスト/配列）を、そのまま扱える形で取得する」こと。
複数の1対多関係を同じSELECTでJOINすると、結果行が直積（A件 × B件）で増え、同じ情報が大量に重複する。
その重複をアプリ側で潰すコスト（整形・ページング・並び替え）が増えるため、粒度ごとにクエリを分割する。

[典型パターン（例）]
親1件に対して
子リストA：3件
子リストB：4件
→ 1クエリJOINだと 3 × 4 = 12行 になり、AもBも重複して返る

[判断基準（応用）]
**「親1件」＋「子リストが2種類以上」** を同時に取りたい
子リストの 並び順/ページング/更新頻度 が異なる
→クエリを分ける **親＋子A** や **親＋子B** など

[基本形]
-- 親（1行）
SELECT ... FROM parent ...
-- 子リストA（N行）
SELECT ... FROM child_a WHERE parent_id = :id ...


# Q16. `GROUP BY` に何を書けばいい？
**A.** ゴールは「どの単位で集計（平均・件数など）するか」を明確にすること。

### 概要
- `GROUP BY` は「同じ値の行を1グループにまとめる」指定。
- `SELECT` に書いた列のうち、`AVG`/`COUNT` などの集計関数で包んでいない列（= 非集計列）は、原則 `GROUP BY` に全て書く。
- 書かないと「どの行の値を出すのか」が曖昧になり、PostgreSQLではエラーになる。







# Q17. SQLの `:book_id` のコロン（:）とは？
**A.** 「後で値を入れる空欄（プレースホルダー）」のこと。プログラム実行時に安全に値を渡す仕組み。

## なぜ安全？
**SQL構造とデータを別々に送る**から。

- ❌ 危険：`"WHERE id = " + userId` → **文字列結合で悪意ある入力が実行** される
- ✅ 安全：`WHERE id = :userId` + 別パラメータ → データは **「文字列」**として扱われるだけ

## 具体例
悪意ある入力：`bookId = "1; DROP TABLE books; --"`

- ❌ 危険（文字列結合）
  - 送られるSQL（1本の文字列）：
    `WHERE id = 1; DROP TABLE books; --`
  - `DROP TABLE` がSQLとして実行されうる

- ✅ 安全（プレースホルダー）
  - DBに送るものが分かれる：
    - SQL：`WHERE id = :bookId`（文章は固定）
    - 値：`"1; DROP TABLE books; --"`（ただのデータ）
  - DBはこの値を「命令」ではなく「1つの値」として扱う  
    → 一致するidが無い/型変換エラーになるだけで、`DROP TABLE` は実行されない






# Q18. `ON CONFLICT` とは？
**A.** ゴールは「INSERT時に重複が起きたら、エラーにせずに更新（または無視）する」こと。UPSERT（INSERT or UPDATE）を1つのSQL文で実現する。



# Q19. `length` / `length()` / `size()` / `count()` の使い分けは？
**A.** ゴールは「何の個数（長さ）を取りたいか」で使い分けること。

### 概要
- 配列の要素数：`length`（フィールド）
- 文字列の文字数：`length()`（メソッド）
- List/Set/Map の要素数：`size()`（メソッド）
- Stream の件数：`count()`（終端操作、戻り値は `long`）

### 基本形
```java
int n1 = array.length;          // 配列
int n2 = text.length();         // 文字列
int n3 = list.size();           // List
int n4 = set.size();            // Set
int n5 = map.size();            // Map（エントリ数）
long n6 = stream.count();       // Stream
```

### 具体例
```java
String[] args = {"--targetDate=2026-02-21"};
String opt = args[0];

int argCount = args.length;   // 1（引数の個数）
int charCount = opt.length(); // 23（文字列の文字数）
```

補足：
- `args.length` は「配列の長さ」なので、CLI引数の個数チェックに使う。
- `args[0].length()` は「1つ目の引数文字列の文字数」。意味が別なので混同しない。

## 概要
- PostgreSQLの `ON CONFLICT` は、**一意制約違反（重複）** が起きたときの処理を指定する句。
- `DO UPDATE SET` で既存レコードを更新、または `DO NOTHING` で無視できる。
- 日次バッチなど「データがあれば更新、なければ挿入」という処理を条件分岐なしに実行できる。

## 基本形
```sql
INSERT INTO テーブル名 (列1, 列2, ...) 
VALUES (値1, 値2, ...)
ON CONFLICT (重複を判定する列)
DO UPDATE SET 列1 = EXCLUDED.列1, ...;
```

## 具体例
```sql
-- 日次集計テーブルへのUPSERT
INSERT INTO daily_book_stats (target_date, book_id, review_count, avg_rating)
VALUES ('2026-01-24', 123, 5, 4.2)
ON CONFLICT (target_date, book_id)  -- この2列の組み合わせが重複したら
DO UPDATE SET
  review_count = EXCLUDED.review_count,  -- 挿入しようとした新しい値で上書き
  avg_rating = EXCLUDED.avg_rating;
```

## `EXCLUDED` とは？
- **挿入しようとした値** を指す特殊なテーブル参照。
- `VALUES` で渡した値にアクセスできる（例：`EXCLUDED.review_count`）。

