import kotlin.math.pow

object ArmstrongNumber {

    fun check(input: Int): Boolean {
        val s = input.toString()
        var sum = 0
        s.length.toDouble().let {
            for (c in s) sum += c.digitToInt().toDouble().pow(it).toInt()
        }
        return sum == input
    }

}
