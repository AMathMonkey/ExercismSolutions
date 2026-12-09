object Darts {

    fun score(x: Number, y: Number): Int =
        Math.hypot(x.toDouble(), y.toDouble()).let {
            when {
                it > 10 -> 0
                it > 5 -> 1
                it > 1 -> 5
                else -> 10
            }
        }
}
