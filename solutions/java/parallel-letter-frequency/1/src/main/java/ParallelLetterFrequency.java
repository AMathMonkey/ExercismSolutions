import java.util.Map;
import java.util.HashMap;
import java.util.Arrays;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.ExecutionException;
import java.lang.InterruptedException;

class ParallelLetterFrequency {

    String[] texts;
    ScheduledThreadPoolExecutor ex;

    ParallelLetterFrequency(String[] texts) {
        this.texts = texts;
        ex = new ScheduledThreadPoolExecutor(4);
    }

    Map<Character, Integer> computeOne(String s) {
        var result = new HashMap<Character, Integer>();
        s.toLowerCase().chars().filter(Character::isLetter)
            .forEach(c -> result.put((char) c, result.getOrDefault((char) c, 0) + 1));
        return result;
    }

    Map<Character, Integer> countLetters() {
        var result = new HashMap<Character, Integer>();
        Arrays.stream(texts)
            .map(s -> ex.submit(() -> computeOne(s)))
            .forEach(future -> {
                try {
                    for (var entry : future.get().entrySet()) 
                        result.put(entry.getKey(), result.getOrDefault(entry.getKey(), 0) + entry.getValue());
                } catch (InterruptedException | ExecutionException e) { }
            });
        return result;
    }

}
