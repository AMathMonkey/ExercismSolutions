object RunLengthEncoding {

    fun encode(input: String): String = buildString {
        var rest = input
        while (rest.length > 0) {
            val c = rest[0]
            val chunk = rest.takeWhile {it == c}
            rest = rest.removePrefix(chunk)
            if (chunk.length > 1) append(chunk.length)
            append(chunk[0])
        }
    }

    fun decode(input: String): String = buildString {
        var rest = input
        while (rest.length > 0) {
            val digits = rest.takeWhile {it.isDigit()}
            val cAndRest = rest.removePrefix(digits)
            val times = if (digits.isEmpty()) 1 else digits.toInt()
            append(cAndRest[0].toString().repeat(times))
            rest = cAndRest.drop(1)
        }
    }
}
