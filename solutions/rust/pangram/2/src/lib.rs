use std::collections::HashSet;

/// Determine whether a sentence is a pangram.
pub fn is_pangram(sentence: &str) -> bool {
    let seen: HashSet<char> = sentence.to_lowercase().chars().filter(|&c| c.is_alphabetic()).collect();
    seen.len() == 26
}
