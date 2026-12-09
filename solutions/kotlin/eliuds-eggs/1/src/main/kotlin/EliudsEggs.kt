object EliudsEggs {

    fun eggCount(number: Int): Int {
        var num = number
        var result = 0
        while (num > 0) {
            result += num and 1
            num = num shr 1
        }
        return result
    }
}
