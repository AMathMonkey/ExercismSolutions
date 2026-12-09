import java.util.StringJoiner;

class Proverb {

    String[] words;

    Proverb(String[] words) {
        this.words = words;
    }

    String recite() {
        var result = new StringJoiner("\n");
        for (int i = 0; i < words.length - 1; ++i)
            result.add("For want of a " + words[i] + " the " + words[i + 1] + " was lost.");
        if (words.length > 0) result.add("And all for the want of a " + words[0] + ".");
        return result.toString();
    }

}
