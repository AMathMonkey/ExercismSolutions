let string_to_list = (string) => {
  let result = ref([]);
  for (i in String.length(string) - 1 downto 0) {
    result := [string.[i], ...result^];
  }
  result^;
};

let list_to_string = (list) => String.concat("", List.map(Char.escaped, list));

let list_equal = (list1, list2) => list_to_string(list1) === list_to_string(list2);

let is_anagram = (target_lower, target_lower_sorted, word_lower) => 
  word_lower !== target_lower && list_equal(target_lower_sorted, List.sort(Char.compare, string_to_list(word_lower)));

let anagrams = (target, candidates) => {
  let target_lower = String.lowercase_ascii(target);
  let target_lower_sorted = List.sort(Char.compare, string_to_list(target_lower));
  List.filter(
    (candidate) => is_anagram(target_lower, target_lower_sorted, String.lowercase_ascii(candidate)), 
    candidates
  );
};
