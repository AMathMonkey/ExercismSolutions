pub fn eggCount(number: usize) usize {
    var result: usize = 0;
    var number1 = number;
    while (number1 > 0) : (number1 >>= 1) {
        result += number1 & 1;
    }
    return result;
}
