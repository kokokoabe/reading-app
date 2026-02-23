package com.readingapp.batch.cli;

import java.time.LocalDate;

public class TargetDateArgumentParser {
    
    // 入力不正時の標準エラー出力として、正常のUsageを定数で用意
    public static final String USAGE = "Usage: daily-book-stats --targetDate=YYYY-MM-DD";

    /**
     * 受理条件（これ以外はすべて入力不正）：
     * - 引数は1個だけ（未知引数は許容しない）
     * - 形式は --targetDate=YYYY-MM-DD
     * - 日付として妥当（存在する日付）
     * - 未来日NG（Asia/Tokyoの今日より後はNG）
     */
    
    public LocalDate parse(String[] args) {
        // TODO 1: argsがnull/長さが1以外なら入力不正として例外
        // throw new InvalidArgumentException("...", USAGE);
        if (args == null || args.length != 1) {
            throw new IllegalArgumentException("引数が不正です" + "\n" + USAGE);
        } 

        // TODO 2: args[0] が "--targetDate=YYYY-MM-DD" の形かチェック
        // 例: 正規表現 or startsWith + 長さチェック
        // 失敗したら例外
        if (args[0] == null || !args[0].startsWith()
        

        // TODO 3: YYYY-MM-DD 部分を LocalDate に変換
        // 失敗（DateTimeParseException 等）したら例外

        // TODO 4: Tokyo基準の今日を取得し、未来日なら例外

        // TODO 5: 正常なら targetDate を return
        return null; // 仮。最後に消す
    }
}
