class IsbnVerifier {
    static boolean isValid(String isbn) {
        def normalized = isbn.replaceAll('-', '')
        normalized ==~ /\d{9}[\dX]/ &&
            normalized.toList().withIndex().sum { c, i ->
                c == 'X' ? 10 : (c as int) * (10 - i)
            } % 11 == 0
    }
}