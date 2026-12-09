/// Check a Luhn checksum.
pub fn is_valid(code: &str) -> bool {
    code.chars().all(|c| c.is_whitespace() || c.is_digit(10)) && {
        let digits: Vec<u32> = code.chars().filter_map(|c| c.to_digit(10)).rev().collect();
        digits.len() > 1 && {
            let odd_sum: u32 = digits.iter().step_by(2).sum();
            let even_sum: u32 = digits.iter().skip(1).step_by(2).map(|i| {
                let doubled = i * 2;
                if doubled > 9 {doubled - 9} else {doubled}
            }).sum();
            (odd_sum + even_sum) % 10 == 0
        }
    }
}
