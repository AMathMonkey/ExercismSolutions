pangram(Sentence) :-
    string_lower(Sentence, Lower),
    string_chars(Lower, Chars),
    include(is_alpha, Chars, Letters),
    sort(Letters, Uniq),
    length(Uniq, 26).
