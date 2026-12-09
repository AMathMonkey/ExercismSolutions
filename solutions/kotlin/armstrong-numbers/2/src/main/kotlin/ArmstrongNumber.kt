import kotlin.math.pow

object ArmstrongNumber {

    fun check(input: Int): Boolean {
        val s = input.toString()
        var sum = 0
        s.length.toDouble().let { len ->
            return s.sumBy {it.digitToInt().toDouble().pow(len).toInt()} == input
        } 
    }

}
