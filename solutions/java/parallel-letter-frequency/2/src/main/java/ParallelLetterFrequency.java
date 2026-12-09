import java.util.Map;
import java.util.HashMap;
import java.util.Arrays;
import java.util.function.Function;
import java.util.stream.Collectors;

class ParallelLetterFrequency {

    String[] texts;

    ParallelLetterFrequency(String[] texts) {
        this.texts = texts;
    }

    Map<Character, Integer> computeOne(String s) {
        return s.toLowerCase().chars().filter(Character::isLetter)
            .mapToObj(i -> (char) i)
            .collect(Collectors.toMap(Function.identity(), c -> 1, (v1, v2) -> v1 + v2));
    }

    Map<Character, Integer> countLetters() {
        return Arrays.stream(texts)
            .parallel()
            .map(this::computeOne)
            .flatMap(m -> m.entrySet().stream())
            .collect(Collectors.groupingByConcurrent(e -> e.getKey(), Collectors.summingInt(e -> e.getValue().intValue())));
    }

}
