
enum class Classification {
    DEFICIENT, PERFECT, ABUNDANT
}

fun classify(naturalNumber: Int): Classification {
    if (naturalNumber < 1) throw RuntimeException("Input must be a natural number")
    return aliquotSum(naturalNumber).let {
        when {
            it < naturalNumber -> Classification.DEFICIENT
            it > naturalNumber -> Classification.ABUNDANT
            else -> Classification.PERFECT
        }
    }
}

private fun aliquotSum(n: Int): Int =
    (1 .. n / 2).asSequence().filter {n % it == 0}.sum()
