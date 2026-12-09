import java.util.BitSet;

class IsogramChecker {

    boolean isIsogram(String phrase) {
        var seen = new BitSet();
        for (char c : phrase.toLowerCase().toCharArray()) {
            if (!Character.isLetter(c)) continue;
            if (seen.get(c)) return false;
            seen.set(c);
        }
        return true;
    }

}
