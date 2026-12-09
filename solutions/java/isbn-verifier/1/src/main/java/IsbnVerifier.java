class IsbnVerifier {

    boolean isValid(String stringToVerify) {
        int mult = 1;
        int sum = 0;
        for (int i = stringToVerify.length() - 1; i >= 0; --i) {
            char c = stringToVerify.charAt(i);
            if (c == '-') continue;
            if (!Character.isDigit(c) && !(mult == 1 && c == 'X')) return false;
            sum += Character.digit(c, 10) * mult++;
        }
        return mult == 11 && sum % 11 == 0;
    }

}
