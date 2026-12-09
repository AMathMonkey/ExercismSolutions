class Triangle<out T : Number>(_a: T, _b: T, _c: T) {

    val isEquilateral: Boolean
    val isIsosceles: Boolean
    val isScalene: Boolean
    
    init {
        val a = _a.toDouble()
        val b = _b.toDouble()
        val c = _c.toDouble()
        
        require(a > 0)
        require(b > 0)
        require(c > 0)
        require(a + b >= c)
        require(a + c >= b)
        require(b + c >= a)
        
        isEquilateral = a == b && b == c
        isIsosceles = a == b || b == c || a == c
        isScalene = a != b && b != c && a != c
    }

}
