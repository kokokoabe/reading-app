# Reading App - Daily Book Statistics Batch Job

## 概要
書籍管理システムの日次集計バッチジョブ（Phase2: 入力処理完成版）

## Phase2 実装範囲
- CLI起動クラス（`DailyBookStatsJobCli`）
- 入力引数の検証・変換（`TargetDateArgumentParser`）
- 業務日クロック（`BusinessClock`）
- 終了コード制御（0/1/2）
- テスト（JUnit5 + Mockito）

**Phase2対象外：** DB処理、集計ロジックは未実装（Serviceはスタブ）

---

## 使い方

### ビルド
```bash
mvn clean package
```

### 実行
```bash
java -cp target/reading-app-1.0-SNAPSHOT.jar com.example.readingapp.DailyBookStatsJobCli --targetDate=2026-02-03
```

または Maven経由：
```bash
mvn exec:java -Dexec.mainClass="com.example.readingapp.DailyBookStatsJobCli" -Dexec.args="--targetDate=2026-02-03"
```

### テスト実行
```bash
mvn test
```

---

## 入力仕様

### 引数形式
```
--targetDate=YYYY-MM-DD
```

### 必須制約
- **必須：** `--targetDate` は必ず指定
- **形式：** `YYYY-MM-DD`（ハイフン区切り、ゼロパディング）
- **許容範囲：** 過去日または当日（業務日基準: Asia/Tokyo）
- **禁止：** 未来日

### 入力不正ケース
以下の場合は **exit code = 2** で即終了（DB処理は実行しない）：
- 引数未指定
- 重複指定（`--targetDate` が複数）
- 空値（`--targetDate=`）
- 形式不正（例: `2026/02/03`, `invalid-date`）
- 未来日（Tokyo業務日より後）

---

## 終了コード

| コード | 意味 | 説明 |
|--------|------|------|
| **0** | 正常終了 | Serviceの処理が成功 |
| **2** | 引数不正 | 入力検証エラー（DB未接続） |
| **1** | その他エラー | 想定外の例外発生 |

---

## 標準出力/エラー出力

### 正常時（stdout）
```
DailyBookStatsService.run called with targetDate: 2026-02-03
```
※Phase2ではスタブ実装のため、実際の集計処理は未実行

### 引数不正時（stderr）
```
ERROR: <理由>
USAGE: --targetDate=YYYY-MM-DD
```

**例：**
```
ERROR: --targetDate is required
USAGE: --targetDate=YYYY-MM-DD
```

```
ERROR: --targetDate must be in YYYY-MM-DD format: 2026/02/03
USAGE: --targetDate=YYYY-MM-DD
```

### 想定外エラー時（stderr）
```
ERROR: Unexpected error occurred
<ExceptionClass>: <message>
```

---

## プロジェクト構成

```
reading-app/
├── pom.xml
├── README.md
└── src/
    ├── main/java/com/example/readingapp/
    │   ├── DailyBookStatsJobCli.java         # メインクラス
    │   ├── TargetDateArgumentParser.java     # 引数パーサ
    │   ├── BusinessClock.java                # 業務日クロック
    │   ├── InvalidArgumentException.java     # カスタム例外
    │   └── DailyBookStatsService.java        # サービス（スタブ）
    └── test/java/com/example/readingapp/
        ├── TargetDateArgumentParserTest.java # パーサのテスト
        └── DailyBookStatsJobCliTest.java     # CLIのテスト
```

---

## 設計方針

### 責務分離
- **CLI：** 起動制御、例外ハンドリング、終了コード変換
- **Parser：** 引数抽出、形式検証、業務ルール検証
- **Clock：** 業務日取得（タイムゾーン固定: Asia/Tokyo）
- **Service：** 集計処理（Phase2ではスタブ）

### テスタビリティ
- `BusinessClock` はインターフェース経由で注入可能
- テストでは固定日付（2026-02-10）でモック化
- `DailyBookStatsService` もモック化し、呼び出し回数を検証

### フレームワーク非依存
- Spring Batchは使用しない
- ログライブラリ不要（stdout/stderrのみ）
- JUnit5 + Mockitoのみ依存

---

## テストケース

### TargetDateArgumentParserTest
- ✅ 正常系（過去日、当日）
- ✅ 未指定 → InvalidArgumentException
- ✅ 重複指定 → InvalidArgumentException
- ✅ 空値 → InvalidArgumentException
- ✅ 形式不正（スラッシュ区切り、文字列）→ InvalidArgumentException
- ✅ 未来日 → InvalidArgumentException
- ✅ 他の引数と混在しても正しく抽出

### DailyBookStatsJobCliTest
- ✅ 正常系（過去日、当日）→ exit code 0、Service呼び出し
- ✅ 引数未指定 → exit code 2、Service呼び出しなし
- ✅ 形式不正 → exit code 2、Service呼び出しなし
- ✅ 未来日 → exit code 2、Service呼び出しなし
- ✅ 想定外例外 → exit code 1

---

## 今後の拡張（Phase3以降）

- DB接続（PostgreSQL想定）
- 日次集計ロジック実装
- トランザクション制御
- エラーログ詳細化
- リトライ機構

---

## 技術スタック

- **Java：** 17
- **ビルドツール：** Maven 3.x
- **テスト：** JUnit 5.10.1 + Mockito 5.8.0
- **タイムゾーン：** Asia/Tokyo（固定）
