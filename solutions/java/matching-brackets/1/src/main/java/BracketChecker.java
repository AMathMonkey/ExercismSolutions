import java.util.ArrayDeque;
import java.util.Objects;

class BracketChecker {
    private final boolean result;

    BracketChecker(String expression) {
        var stack = new ArrayDeque<Character>();
        for (char c : expression.toCharArray()) {
            switch (c) {
                case '[', '(', '{' -> {
                    stack.addLast(switch (c) {
                        case '[' -> ']';
                        case '(' -> ')';
                        case '{' -> '}';
                        default -> throw new RuntimeException("Unreachable");
                    });
                }
                case ']', ')', '}' -> {
                    if (!Objects.equals(c, stack.pollLast())) {
                        result = false;
                        return;
                    }
                }
                default -> {}
            }
        }
        result = stack.isEmpty();
    }

    boolean areBracketsMatchedAndNestedCorrectly() {
        return result;
    }

}