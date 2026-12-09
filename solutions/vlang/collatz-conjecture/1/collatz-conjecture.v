module main

fn collatz(number int) !int {
    if number < 1 {
        return error('Number should be positive')
    }
    mut n := number
    mut res := 0
    for n > 1 {
        if n % 2 == 0 {
            n /= 2
        } else {
            n = n * 3 + 1
        }
        res++
    }
    return res
}
