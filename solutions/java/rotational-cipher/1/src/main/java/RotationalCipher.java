class RotationalCipher {

    private final char shiftKey;

    RotationalCipher(int shiftKey) {
        this.shiftKey = (char) shiftKey;
    }

    String rotate(String data) {
        var result = new StringBuilder();
        for (char c : data.toCharArray()) 
            result.append(rotateOne(c));
        return result.toString();
    }

    private char rotateOne(char c) {
        char base;
        if (Character.isUpperCase(c)) base = 'A';
        else if (Character.isLowerCase(c)) base = 'a';
        else return c;
        return (char) ((c - base + shiftKey) % 26 + base);
    }

}
