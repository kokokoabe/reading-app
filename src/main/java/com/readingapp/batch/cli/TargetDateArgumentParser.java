package com.readingapp.batch.cli;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.format.DateTimeParseException;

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
        if (args == null || args.length != 1) {
            throw new IllegalArgumentException("引数が不正です" + "\n" + USAGE);
        }

        String arg = args[0];
        String prefix = "--targetDate=";
        if (arg == null || !arg.startsWith(prefix)) {
            throw new IllegalArgumentException("引数が不正です" + "\n" + USAGE);
        }

        String datePart = arg.substring(prefix.length());
        if (!datePart.matches("\\d{4}-\\d{2}-\\d{2}")) {
            throw new IllegalArgumentException("引数が不正です" + "\n" + USAGE);
        }

        LocalDate targetDate;
        try {
            targetDate = LocalDate.parse(datePart);
        } catch (DateTimeParseException e) {
            throw new IllegalArgumentException("引数が不正です" + "\n" + USAGE, e);
        }

        LocalDate todayTokyo = LocalDate.now(ZoneId.of("Asia/Tokyo"));
        if (targetDate.isAfter(todayTokyo)) {
            throw new IllegalArgumentException("引数が不正です" + "\n" + USAGE);
        }

        return targetDate;
    }
}
