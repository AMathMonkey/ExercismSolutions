object Darts {

    fun score(x: Number, y: Number): Int {
        Math.hypot(x.toDouble(), y.toDouble()).let {
            return if (it > 10) 0
                else if (it > 5) 1
                else if (it > 1) 5
                else 10
        }
    }
}
