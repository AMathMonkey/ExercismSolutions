pub fn build_proverb(list: &[&str]) -> String {
    let mut lines = list.iter().zip(list.iter().skip(1))
        .map(|(s1, s2)| format!("For want of a {s1} the {s2} was lost."))
        .collect::<Vec<String>>();
    if !list.is_empty() {
        lines.push(format!("And all for the want of a {}.", list[0]));
    }
    lines.join("\n")
}
