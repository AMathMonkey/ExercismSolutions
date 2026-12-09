import java.util.*;
import java.util.function.*;
import java.util.stream.*;
import java.nio.file.*;

class GrepTool {
    private boolean multiFiles = false;
    private boolean lineNumbers = false;
    private boolean onlyNames = false;
    private boolean caseInsensitive = false;
    private boolean invert = false;
    private boolean wholeMatch = false;

    String grep(String pattern, List<String> flags, List<String> files) {
        multiFiles = files.size() > 1;
        List<String> result = new ArrayList<>();
        parseFlags(flags);
        Predicate<String> pred = getPred(pattern);
        for (String fileName : files) {
            result.addAll(parseOneFile(pred, fileName));
        }
        return result.stream().collect(Collectors.joining("\n"));
    }

    private void parseFlags(List<String> flags) {
        for (String f : flags) {
            switch (f) {
                case "-n" -> {lineNumbers = true;}
                case "-l" -> {onlyNames = true;}
                case "-i" -> {caseInsensitive = true;}
                case "-v" -> {invert = true;}
                case "-x" -> {wholeMatch = true;}
            }
        }
    }

    private Predicate<String> getPred(String pattern) {
        Predicate<String> pred = 
            caseInsensitive && wholeMatch ? (line) -> line.equalsIgnoreCase(pattern) :
            caseInsensitive ? (line) -> line.toLowerCase().indexOf(pattern.toLowerCase()) >= 0 :
            wholeMatch ? (line) -> line.equals(pattern) :
            (line) -> line.indexOf(pattern) >= 0;
        return invert ? pred.negate() : pred;
    }

    private List<String> parseOneFile(Predicate<String> pred, String fileName) {
        List<String> result = new ArrayList<>();
        try (Stream<String> lines = Files.lines(Path.of(fileName))) {
            if (onlyNames) {
                if (lines.anyMatch(pred)) result.add(fileName);
            } else if (lineNumbers) {
                int lineNum = 1;
                var it = lines.iterator();
                while (it.hasNext()) {
                    String line = it.next();
                    if (pred.test(line)) {
                        result.add((multiFiles ? fileName + ":" : "") + lineNum + ":" + line);
                    }
                    ++lineNum;
                }
            } else {
                lines.filter(pred)
                    .map(line -> (multiFiles ? fileName + ":" : "") + line)
                    .collect(Collectors.toCollection(() -> result));
            }
        } catch (java.io.IOException ignored) {}
        return result;
    }

}