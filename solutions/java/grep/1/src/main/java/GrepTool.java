import java.util.*;
import java.util.function.*;
import java.util.stream.*;
import java.nio.file.*;

class GrepTool {

    String grep(String pattern, List<String> flags, List<String> files) {
        boolean multiFiles = files.size() > 1;
        boolean lineNumbers = false;
        boolean onlyNames = false;
        boolean caseInsensitive = false;
        boolean invert = false;
        boolean wholeMatch = false;
        List<String> result = new ArrayList<>();
        for (String f : flags) {
            switch (f) {
                case "-n" -> {lineNumbers = true;}
                case "-l" -> {onlyNames = true;}
                case "-i" -> {caseInsensitive = true;}
                case "-v" -> {invert = true;}
                case "-x" -> {wholeMatch = true;}
            }
        }
        Predicate<String> pred = 
            caseInsensitive && wholeMatch ? (line) -> line.equalsIgnoreCase(pattern) :
            caseInsensitive ? (line) -> line.toLowerCase().indexOf(pattern.toLowerCase()) >= 0 :
            wholeMatch ? (line) -> line.equals(pattern) :
            (line) -> line.indexOf(pattern) >= 0;
        if (invert) pred = pred.negate();
        for (String file : files) {
            try (Stream<String> lines = Files.lines(Path.of(file))) {
                if (onlyNames) {
                    if (lines.anyMatch(pred)) result.add(file);
                } else if (!lineNumbers) {
                    lines.filter(pred)
                        .map(line -> (multiFiles ? file + ":" : "") + line)
                        .collect(Collectors.toCollection(() -> result));
                } else {
                    int lineNum = 1;
                    var it = lines.iterator();
                    while (it.hasNext()) {
                        String line = it.next();
                        if (pred.test(line)) {
                            result.add((multiFiles ? file + ":" : "") + lineNum + ":" + line);
                        }
                        ++lineNum;
                    }
                }
            } catch (java.io.IOException ignored) {}
        }
        return result.stream().collect(Collectors.joining("\n"));
    }

}