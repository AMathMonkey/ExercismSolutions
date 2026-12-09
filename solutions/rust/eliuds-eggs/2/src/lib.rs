pub fn egg_count(display_value: u32) -> usize {
    let mut v = display_value as usize;
    let mut result = 0;
    while v > 0 {
        result += v & 1;
        v >>= 1;
    }
    result
}
