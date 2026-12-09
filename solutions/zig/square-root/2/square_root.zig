pub fn squareRoot(radicand: usize) usize {
    var left: usize = 0;
    var right = radicand;
    while (true) {
        const middle = left + (right - left) / 2;
        const sqr = middle * middle;
        if (sqr < radicand) left = middle + 1
        else if (sqr > radicand) right = middle - 1
        else return middle;
    }
}
