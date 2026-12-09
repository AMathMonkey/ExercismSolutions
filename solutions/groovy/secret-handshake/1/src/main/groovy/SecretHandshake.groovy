class SecretHandshake {

    static order = ['wink', 'double blink', 'close your eyes', 'jump', 'reverse']

    static List<String> commands(int number) {
        def result = []
        order.eachWithIndex { it, i ->
            if (number & (1 << i)) {
                if (it == 'reverse') result.reverse(true)
                else result << it
            }
        }
        result
    }
}
