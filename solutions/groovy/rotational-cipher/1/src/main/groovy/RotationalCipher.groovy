class RotationalCipher {
    private int key

    RotationalCipher(int key) {
        this.key = key
    }

    String rotate(String cipherText) {
        def result = new StringBuilder()
        for (s in cipherText) {
            def c = s as char
            def base = 'A' as char
            if (c.lowerCase) base = 'a' as char
            else if (!c.upperCase) {
                result << c
                continue
            }
            result << (((c - base + key) % 26 + base) as char)
        }
        result as String
    }
}
