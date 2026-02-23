-- 集計結果格納の二次テーブル
CREATE TABLE IF NOT EXISTS daily_book_stats (
  target_date   date        NOT NULL,
  book_id       bigint      NOT NULL,
  PRIMARY KEY (target_date, book_id),
  review_count  integer     NOT NULL,
--   numericとは、小数点を含む数値を格納するためのデータ型です。
-- numeric(4,2)は、全体で4桁、そのうち小数点以下が2桁であることを意味します。
  avg_rating    numeric(4,2),
  updated_at    timestamptz NOT NULL DEFAULT now()
);
