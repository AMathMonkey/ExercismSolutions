{
    if ($0 !~ /^[0-9 ]+$/) {
        print "false"; exit 0
    }
    patsplit($0, digits, /[0-9]/)
    len = length(digits)
    if (len < 2) {
        print "false"; exit 0
    }
    sum = 0
    for (i = len; i > 0; --i) {
        if ((len - i) % 2 != 0) {
            digit = digits[i] * 2
            sum += digit - (digit > 9 ? 9 : 0)
        } else sum += digits[i]
    }
    print sum % 10 == 0 ? "true" : "false"
}