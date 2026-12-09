pub fn raindrops(n: u32) -> String {
    let f3 = n % 3 == 0;
    let f5 = n % 5 == 0;
    let f7 = n % 7 == 0;
    format!(
        "{}{}{}{}", 
        if f3 {"Pling"} else {""},
        if f5 {"Plang"} else {""},
        if f7 {"Plong"} else {""},
        if !(f3 || f5 || f7) {n.to_string()} else {"".to_string()},
    )
}
