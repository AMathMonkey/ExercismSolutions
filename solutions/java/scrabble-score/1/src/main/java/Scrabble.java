import java.util.Map;
import java.util.HashMap;

class Scrabble {

    private static Map<Character, Integer> MAPPINGS = new HashMap<>();
    static {
        addMappings("AEIOULNRST", 1);
        addMappings("DG", 2);
        addMappings("BCMP", 3);
        addMappings("FHVWY", 4);
        addMappings("K", 5);
        addMappings("JX", 8);
        addMappings("QZ", 10);
    }

    private static void addMappings(String s, int v) {
        for (char c : s.toCharArray()) MAPPINGS.put(c, v);
    }

    private int score = 0;

    Scrabble(String word) {
        for (char c : word.toUpperCase().toCharArray()) {
            score += MAPPINGS.get(c);
        }
    }

    int getScore() {
        return score;
    }

}
