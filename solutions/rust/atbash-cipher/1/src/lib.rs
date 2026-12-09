
fn encode_char(c: char) -> Option<char> {
    if !c.is_ascii_alphanumeric() {return None}
    if c.is_ascii_digit() {return Some(c)}
    std::char::from_u32((25 - (u32::from(c.to_ascii_lowercase()) - 97)) + 97)
}

/// "Encipher" with the Atbash cipher.
pub fn encode(plain: &str) -> String {
    let encoded_chars: Vec<char> = plain.chars().filter_map(|c| encode_char(c)).collect();
    encoded_chars.chunks(5).map(|sl| String::from_iter(sl)).collect::<Vec<String>>().join(" ")
}

/// "Decipher" with the Atbash cipher.
pub fn decode(cipher: &str) -> String {
    String::from_iter(cipher.chars().filter_map(|c| encode_char(c)))
}
