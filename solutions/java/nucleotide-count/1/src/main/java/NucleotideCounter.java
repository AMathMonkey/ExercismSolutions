import java.util.HashMap;
import java.util.Map;

class NucleotideCounter {

    private Map<Character, Integer> nucleotideCounts = 
        new HashMap<>(Map.of('A', 0, 'C', 0, 'G', 0, 'T', 0));

    NucleotideCounter(String sequence) {
        for (char c : sequence.toCharArray())
            nucleotideCounts.compute(c, (_k, prev) -> {
                if (prev == null) throw new IllegalArgumentException();
                return prev + 1;
            });
    }

    Map<Character, Integer> nucleotideCounts() {
        return nucleotideCounts;
    }

}