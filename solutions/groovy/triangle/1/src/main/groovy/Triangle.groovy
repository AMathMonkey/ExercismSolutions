class Triangle {

    Number a
    Number b
    Number c
    boolean valid

    Triangle(a, b, c) {
        if (a + b >= c && b + c >= a && a + c >= b && a > 0 && b > 0 && c > 0) {
            this.a = a
            this.b = b
            this.c = c
            valid = true
        } else valid = false
    }

    boolean isEquilateral() {
        valid && a == b && b == c
    }

    boolean isIsosceles() {
        valid && (a == b || b == c || a == c)
    }

    boolean isScalene() {
        valid && a != b && b != c && a != c
    }

}
