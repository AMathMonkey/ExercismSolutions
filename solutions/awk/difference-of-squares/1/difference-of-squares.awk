BEGIN {
    FS = ","
}

END {
    if ($1 == "square_of_sum") print squareOfSum($2)
    else if ($1 == "sum_of_squares") print sumOfSquares($2)
    else if ($1 == "difference") print squareOfSum($2) - sumOfSquares($2)
}

function sumOfSquares(n) {
    return (n * (n + 1) * (2 * n + 1)) / 6
}

function squareOfSum(n) {
    return ((n * (n + 1)) / 2) ^ 2
}