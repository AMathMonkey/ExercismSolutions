rna_transcription(Rna, Dna) :-
    string_chars(Rna, Chars),
    maplist(complement, Chars, Mapped),
    string_chars(Dna, Mapped).

complement('G', 'C').
complement('C', 'G').
complement('T', 'A').
complement('A', 'U').