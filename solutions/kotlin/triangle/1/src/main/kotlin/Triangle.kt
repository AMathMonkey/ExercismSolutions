class Triangle<out T : Number>(_a: T, _b: T, _c: T) {

    val isEquilateral: Boolean
    val isIsosceles: Boolean
    val isScalene: Boolean
    
    init {
        val a = _a.toDouble()
        val b = _b.toDouble()
        val c = _c.toDouble()
        if (a <= 0 || b <= 0 || c <= 0 || a + b < c || a + c < b || b + c < a) throw IllegalArgumentException()
        isEquilateral = a == b && b == c
        isIsosceles = a == b || b == c || a == c
        isScalene = a != b && b != c && a != c
    }

}
