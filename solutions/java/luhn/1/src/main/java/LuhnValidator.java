class LuhnValidator {

    boolean isValid(String candidate) {
        int len = candidate.length();
        int digits = 0;
        int sum = 0;
        boolean even = false;
        for (int i = len - 1; i >= 0; --i) {
            char c = candidate.charAt(i);
            if (Character.isDigit(c)) {
                ++digits;
                int v = Character.getNumericValue(c);
                sum += v;
                if (even) {
                    sum += v;
                    if (v >= 5) sum -= 9;
                }
                even = !even;
            } else if (c != ' ') return false;
        }
        return digits > 1 && sum % 10 == 0;
    }

}
