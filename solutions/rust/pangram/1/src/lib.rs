use std::collections::HashSet;

/// Determine whether a sentence is a pangram.
pub fn is_pangram(sentence: &str) -> bool {
    let mut seen = HashSet::new();
    sentence.to_lowercase().chars().filter(|&c| c.is_alphabetic()).for_each(|c| {seen.insert(c);});
    seen.len() == 26
}
