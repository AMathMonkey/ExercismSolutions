pub fn egg_count(display_value: u32) -> usize {
    let mut v = display_value;
    let mut result = 0;
    while v > 0 {
        result += (v & 1) as usize;
        v >>= 1;
    }
    result
}
