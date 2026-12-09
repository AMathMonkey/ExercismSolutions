object RunLengthEncoding {

    fun encode(input: String): String = buildString {
        var prev = '?'
        var count = 0
        for (c in input) {
            if (c != prev || count == 0) {
                if (count != 0) {
                    if (count != 1) append(count)
                    append(prev)
                }
                prev = c
                count = 1
            } else count += 1
        }
        if (count > 1) append(count)
        if (count > 0) append(prev)
    }

    fun decode(input: String): String = buildString {
        val numChars = StringBuilder()
        for (c in input) {
            if (c.isDigit()) {
                numChars.append(c)
            } else {
                append(c.toString().repeat(if (numChars.length == 0) 1 else numChars.toString().toInt()))
                numChars.clear()
            }
        }
    }
}
