use std::collections::HashSet;

fn sorted_lower_str(s: &str) -> String {
    let mut v: Vec<char> = s.to_lowercase().chars().collect();
    v.sort_unstable();
    String::from_iter(v)
}

pub fn anagrams_for<'a>(word: &str, possible_anagrams: &[&'a str]) -> HashSet<&'a str> {
    let lower_word = sorted_lower_str(word);
    possible_anagrams.iter()
        .filter(|&&an| !an.eq_ignore_ascii_case(word) && sorted_lower_str(an) == lower_word)
        .map(|&an| an).collect()
}
