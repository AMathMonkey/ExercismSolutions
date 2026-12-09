class PhoneNumber {
    static String clean(String input) {
        def digits = input.iterator().collectMany {
            if ((it as char).digit) [it as int]
            else if ('() -+.'.contains(it)) []
            else throw new Exception()
        }
        if (digits.size() !in 10..11) throw new Exception()
        if (digits.size() == 11) {
            if (digits[0] != 1) throw new Exception()
            digits = digits.drop(1)
        }
        if ([0, 3].any{digits[it] < 2}) throw new Exception()
        digits.join()
    }
}
