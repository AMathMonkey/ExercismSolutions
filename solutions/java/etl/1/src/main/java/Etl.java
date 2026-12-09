import java.util.List;
import java.util.Map;
import java.util.HashMap;

class Etl {
    Map<String, Integer> transform(Map<Integer, List<String>> old) {
        var result = new HashMap<String, Integer>();
        for (var e : old.entrySet()) {
            int score = e.getKey();
            for (String letter : e.getValue()) result.put(letter.toLowerCase(), score);
        }
        return result;
    }
}
