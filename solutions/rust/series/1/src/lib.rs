pub fn series(digits: &str, len: usize) -> Vec<String> {
    let mut result = vec![];
    let digits_len = digits.len();
    if len > digits_len {return result}
    for i in 0 ..= digits_len - len {
        result.push(digits[i .. i + len].to_string())
    }
    result
}
