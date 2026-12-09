anagram(Word, Candidate) :-
    string_lower(Word, WordL),
    string_lower(Candidate, CandidateL),
    WordL \= CandidateL,
    string_chars(WordL, WordChars),
    string_chars(CandidateL, CandidateChars),
    msort(WordChars, WordSorted),
    msort(CandidateChars, CandidateSorted),
    WordSorted = CandidateSorted.

anagram(Word, Candidates, Anagrams) :-
    include(anagram(Word), Candidates, Anagrams).
