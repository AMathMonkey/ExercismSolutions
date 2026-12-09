public class LogLine {

    private String logLine;
    private LogLevel logLevel;

    public LogLine(String logLine) {
        this.logLine = logLine;
        logLevel = switch (logLine.substring(1, 4)) {
            case "TRC" -> LogLevel.TRACE;
            case "DBG" -> LogLevel.DEBUG;
            case "INF" -> LogLevel.INFO;
            case "WRN" -> LogLevel.WARNING;
            case "ERR" -> LogLevel.ERROR;
            case "FTL" -> LogLevel.FATAL;
            default -> LogLevel.UNKNOWN;
        };
    }

    public LogLevel getLogLevel() {
        return logLevel;
    }

    public String getOutputForShortLog() {
        int code = switch (logLevel) {
            case LogLevel.UNKNOWN -> 0;
            case LogLevel.TRACE -> 1;
            case LogLevel.DEBUG -> 2;
            case LogLevel.INFO -> 4;
            case LogLevel.WARNING -> 5;
            case LogLevel.ERROR -> 6;
            case LogLevel.FATAL -> 42;
        };
        return code + ":" + logLine.substring(7);
    }
}
