pub fn is_armstrong_number(num: u32) -> bool {
    let s = num.to_string();
    let len: u32 = s.len().try_into().unwrap();
    num as u64 == s.chars().fold(0, |acc, c| acc + (c.to_digit(10).unwrap() as u64).pow(len))
}
