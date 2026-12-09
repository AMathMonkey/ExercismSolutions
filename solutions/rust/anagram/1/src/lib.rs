use std::collections::HashSet;

fn sorted_lower_str(s: &str) -> String {
    let mut v: Vec<char> = s.to_lowercase().chars().collect();
    v.sort_unstable();
    String::from_iter(v)
}

pub fn anagrams_for<'a>(word: &str, possible_anagrams: &[&'a str]) -> HashSet<&'a str> {
    let mut result = HashSet::new();
    let lower_word = sorted_lower_str(word);
    for &an in possible_anagrams {
        if an.eq_ignore_ascii_case(word) {continue}
        if sorted_lower_str(an) == lower_word {result.insert(an);}
    }
    result
}
