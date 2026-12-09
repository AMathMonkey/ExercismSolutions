import java.util.BitSet;

public class PangramChecker {

    public boolean isPangram(String input) {
        var seen = new BitSet();
        for (char c : input.toLowerCase().toCharArray())
            if (Character.isLetter(c)) seen.set(c);
        return seen.cardinality() == 26;
    }

}
