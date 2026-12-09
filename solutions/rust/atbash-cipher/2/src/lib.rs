
fn encode_char(c: char) -> Option<char> {
    if !c.is_ascii_alphanumeric() {return None}
    if c.is_ascii_digit() {return Some(c)}
    std::char::from_u32((25 - (u32::from(c.to_ascii_lowercase()) - 97)) + 97)
}

/// "Encipher" with the Atbash cipher.
pub fn encode(plain: &str) -> String {
    let encoded_chars: Vec<_> = plain.chars().filter_map(encode_char).collect();
    encoded_chars.chunks(5).map(String::from_iter).collect::<Vec<_>>().join(" ")
}

/// "Decipher" with the Atbash cipher.
pub fn decode(cipher: &str) -> String {
    String::from_iter(cipher.chars().filter_map(encode_char))
}
