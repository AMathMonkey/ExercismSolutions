import java.util.Map;
import java.util.stream.Collectors;
import java.util.regex.Pattern;
import java.util.regex.MatchResult;

class WordCount {
    private static Pattern WORD_PATTERN = Pattern.compile("\\w(?:'?\\w)*");
    
    public Map<String, Integer> phrase(String input) {
        return WORD_PATTERN.matcher(input.toLowerCase()).results()
            .collect(Collectors.toMap(MatchResult::group, v -> 1, (a, b) -> a + b));
    }
}
