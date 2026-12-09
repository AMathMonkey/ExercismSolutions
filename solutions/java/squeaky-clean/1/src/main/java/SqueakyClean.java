class SqueakyClean {
    static String clean(String identifier) {
        var result = new StringBuilder();
        for (int i = 0, len = identifier.length(); i < len; ++i) {
            char c = identifier.charAt(i);
            if (c == ' ') {
                result.append('_');
            } else if (c == '-' && i < len - 1) {
                char c1 = identifier.charAt(i + 1);
                if (Character.isLetter(c1)) {
                    result.append(Character.toUpperCase(identifier.charAt(i + 1)));
                    i += 1;
                }
            } else if (Character.isLetter(c)) result.append(c);
            else if (c == '0') result.append('o');
            else if (c == '1') result.append('l');
            else if (c == '3') result.append('e');
            else if (c == '4') result.append('a');
            else if (c == '7') result.append('t');
        }
        return result.toString();
    }
}
