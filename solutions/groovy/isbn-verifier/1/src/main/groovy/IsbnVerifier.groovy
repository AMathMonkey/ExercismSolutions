class IsbnVerifier {
    static boolean isValid(String isbn) {
        int mul = 10
        int sum = 0
        for (c in isbn) {
            if (mul < 1) return false
            if (c == '-') continue
            if (c == 'X') {
                if (mul != 1) return false
                sum += 10
            } else {
                if (!(c ==~ /[0-9]/)) return false
                sum += mul * (c as int)
            }
            --mul
        }
        mul == 0 && sum % 11 == 0
    }
}