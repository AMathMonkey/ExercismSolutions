import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

class Etl {
    Map<String, Integer> transform(Map<Integer, List<String>> old) {
        return old.entrySet().stream().flatMap(e -> {
            int score = e.getKey();
            return e.getValue().stream().map(s -> Map.entry(s.toLowerCase(), score));
        }).collect(Collectors.toMap(Map.Entry::getKey, Map.Entry::getValue));
    }
}
