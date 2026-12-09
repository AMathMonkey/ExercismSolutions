pub fn collatz(n: u64) -> Option<u64> {
    if n <= 0 {return None}
    let mut n1 = n;
    let mut steps = 0;
    while n1 > 1 {
        if n1 & 1 == 1 {
            n1 = n1 * 3 + 1;
        } else {
            n1 /= 2;
        }
        steps += 1;
    }
    Some(steps)
}
