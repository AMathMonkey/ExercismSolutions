/// Check a Luhn checksum.
pub fn is_valid(code: &str) -> bool {
    let mut digits = vec![];
    for c in code.chars() {
        if let Some(digit) = c.to_digit(10) {
            digits.push(digit);
        } else if !c.is_whitespace() {
            return false;
        }
    }
    digits.len() > 1 && {
        let odd_sum: u32 = digits.iter().rev().step_by(2).sum();
        let even_sum: u32 = digits.iter().rev().skip(1).step_by(2).map(|i| {
            let doubled = i * 2;
            if doubled > 9 {doubled - 9} else {doubled}
        }).sum();
        (odd_sum + even_sum) % 10 == 0
    }
}
