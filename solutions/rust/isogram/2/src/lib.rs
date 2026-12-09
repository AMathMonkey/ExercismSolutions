pub fn check(candidate: &str) -> bool {
    let mut seen = std::collections::HashSet::new();
    candidate.to_lowercase().chars()
        .filter(|c| c.is_ascii_alphabetic())
        .all(|c| seen.insert(c))
}
