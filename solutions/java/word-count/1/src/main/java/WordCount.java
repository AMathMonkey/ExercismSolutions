import java.util.HashMap;
import java.util.Map;
import java.util.Objects;
import java.util.regex.Pattern;

class WordCount {
    private static Pattern WORD_PATTERN = Pattern.compile("\\w(?:'?\\w)*");
    
    public Map<String, Integer> phrase(String input) {
        var result = new HashMap<String, Integer>();
        var matcher = WORD_PATTERN.matcher(input.toLowerCase());
        while (matcher.find()) result.compute(matcher.group(), 
                (_k, prev) -> Objects.requireNonNullElse(prev, 0) + 1);
        return result;
    }
}
