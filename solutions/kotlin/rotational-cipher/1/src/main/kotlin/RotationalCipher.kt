class RotationalCipher(val rot: Int) {
    fun encode(text: String): String = buildString {
        for (c in text) {
            append(
                if (c.isLowerCase()) {
                    ((c.code - 'a'.code + rot) % 26 + 'a'.code).toChar()
                } else if (c.isUpperCase()) {
                    ((c.code - 'A'.code + rot) % 26 + 'A'.code).toChar()
                } else {
                    c
                }
            )
        }
    }
}
