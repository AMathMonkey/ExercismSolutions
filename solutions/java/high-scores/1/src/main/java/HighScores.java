import java.util.List;
import java.util.Collections;

class HighScores {
    private final List<Integer> scores;

    public HighScores(List<Integer> highScores) {
        scores = highScores;
    }

    List<Integer> scores() {
        return scores;
    }

    Integer latest() {
        return scores.get(scores.size() - 1);
    }

    Integer personalBest() {
        return scores.stream().sorted(Collections.reverseOrder()).findFirst().orElseThrow();
    }

    List<Integer> personalTopThree() {
        return scores.stream().sorted(Collections.reverseOrder()).limit(3).toList();
    }

}
