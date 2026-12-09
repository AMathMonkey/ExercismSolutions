import kotlin.math.pow

object ArmstrongNumber {

    fun check(input: Int): Boolean {
        val s = input.toString()
        val len = s.length.toDouble()
        return s.sumBy {it.digitToInt().toDouble().pow(len).toInt()} == input
    }

}
