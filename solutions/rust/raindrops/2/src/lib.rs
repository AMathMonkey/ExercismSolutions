pub fn raindrops(n: u32) -> String {
    let f3 = n % 3 == 0;
    let f5 = n % 5 == 0;
    let f7 = n % 7 == 0;
    let mut result = String::new();
    if f3 {result.push_str("Pling")}
    if f5 {result.push_str("Plang")}
    if f7 {result.push_str("Plong")}
    if !(f3 || f5 || f7) {result.push_str(n.to_string().as_str())}
    result
}
