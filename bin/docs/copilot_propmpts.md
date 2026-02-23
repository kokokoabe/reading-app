# Copilot Chat 指示テンプレ（reading-app_PJ）

## 共通（毎回先頭に貼る）
あなたはこのリポジトリのCopilotです。以下を必ず前提にして回答してください。
- .github/copilot-instructions.md（PJルール）
- docs/status.yaml（現在地）
- docs/10_db_and_query2.md（DB/Query2固定仕様）
回答では、参照したファイル名と該当章（見出し）を明記してください。
SQLはNamedParameter（:param）で明示し、Javaは最小構成で提案してください。

---

## Phase2（Batch）: daily_book_stats を進めたい
目的：--targetDate=YYYY-MM-DD で日次集計を作るバッチを作りたい。
要件：冪等性（同targetDate再実行で結果が壊れない）、Tx境界が説明できる、入力不正は即失敗、DB例外は握り潰さない。

1) daily_book_stats のDDL案（主キー/ユニーク制約含む）を提示して
2) 冪等性は delete-insert 方針で進める前提で、Repository用SQL案を出して
3) 最小のクラス構成（Job/Service/Repository）とメソッドシグネチャを提案して
4) 単体テスト（正常/入力不正）の観点とMockitoスタブ例を示して
