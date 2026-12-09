class Darts {

    static int score(x, y) {
        switch (Math.sqrt(x ** 2 + y ** 2)) {
            case {it > 10}: 0; break
            case {it > 5}: 1; break
            case {it > 1}: 5; break
            default: 10
        }
    }
}