import java.util.Arrays;
import java.util.List;

class Anagram {
    private final String wordLower;
    private final String wordSorted;
    
    public Anagram(String word) {
        wordLower = word.toLowerCase();
        char[] chars = wordLower.toCharArray();
        Arrays.parallelSort(chars);
        wordSorted = new String(chars);
    }

    public List<String> match(List<String> candidates) {
        return candidates.stream()
            .filter(can -> {
                String lower = can.toLowerCase();
                if (wordLower.equals(lower)) return false;
                char[] chars = lower.toCharArray();
                Arrays.parallelSort(chars);
                return wordSorted.equals(new String(chars));
            }).toList();
    }

}
