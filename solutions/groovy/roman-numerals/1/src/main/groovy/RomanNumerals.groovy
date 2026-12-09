class RomanNumerals {
    RomanNumerals() {
        Integer.metaClass.getRoman = { ->
            def n = delegate
            StringBuilder result = []
            def check = { x, s ->
                while (n >= x) {
                    n -= x
                    result << s
                    true
                }
            } 
            check(1000, 'M')
            check(900, 'CM')
            check(500, 'D')
            check(400, 'CD')
            check(100, 'C')
            check(90, 'XC')
            check(50, 'L')
            check(40, 'XL')
            check(10, 'X')
            check(9, 'IX')
            check(5, 'V')
            check(4, 'IV')
            check(1, 'I')
            result as String
        }
    }
}
