class Atbash {

    String encode(String input) {
        var sb = new StringBuilder();
        int i = 1;
        for (char c : input.toLowerCase().toCharArray()) {
            boolean letter = Character.isLetter(c);
            boolean number = Character.isDigit(c);
            if (!letter && !number) continue;
            if (letter) sb.append(flip(c));
            else if (number) sb.append(c);
            if (i % 5 == 0) sb.append(' ');
            ++i;
        }
        return sb.toString().trim();
    }

    String decode(String input) {
        var sb = new StringBuilder();
        for (char c : input.toCharArray()){
            if (Character.isLetter(c)) sb.append(flip(c));
            else if (Character.isDigit(c)) sb.append(c);
        }
        return sb.toString();
    }

    private static char flip(char in) {
        return (char) ('z' - in + 'a');
    }

}
