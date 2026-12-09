use std::sync::LazyLock;
use std::collections::HashMap;

static MAPPINGS: LazyLock<HashMap<char, u64>> = LazyLock::new(|| {
    let mut hash = HashMap::new();
    for c in "AEIOULNRST".chars() {hash.insert(c, 1);}
    for c in "DG".chars() {hash.insert(c, 2);}
    for c in "BCMP".chars() {hash.insert(c, 3);}
    for c in "FHVWY".chars() {hash.insert(c, 4);}
    hash.insert('K', 5);
    for c in "JX".chars() {hash.insert(c, 8);}
    for c in "QZ".chars() {hash.insert(c, 10);}
    hash
});

/// Compute the Scrabble score for a word.
pub fn score(word: &str) -> u64 {
    word.to_ascii_uppercase().chars().map(|c| MAPPINGS.get(&c).copied().unwrap_or_default()).sum()
}
