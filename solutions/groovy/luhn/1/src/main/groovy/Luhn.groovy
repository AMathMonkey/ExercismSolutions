class Luhn {

    static boolean valid(String value) {
        def chars = value.toList()
        if (!chars.every {it ==~ /[0-9 ]/}) return false
        chars -= ' '
        def len = chars.size()
        if (len <= 1) return false
        def sum = 0
        len.times {
            def d = chars[len - 1 - it] as int
            if (it % 2 == 0) sum += d 
            else {
                def doubled = d * 2
                sum += doubled
                if (doubled > 9) sum -= 9
            }
        }
        sum % 10 == 0
    }
}
