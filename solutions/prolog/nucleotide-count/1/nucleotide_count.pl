nucleotide_count(Input, Counts) :-
    string_chars('ACGT', Valid),
    string_chars(Input, InList),
    maplist([X]>>member(X, Valid), InList),
    count('A', InList, As),
    count('C', InList, Cs),
    count('G', InList, Gs),
    count('T', InList, Ts),
    Counts = [('A', As), ('C', Cs), ('G', Gs), ('T', Ts)].

count(_, [], 0).
count(Elem, [First | Rest], Result) :-
    count(Elem, Rest, ResultRec),
    (First = Elem -> Result is ResultRec + 1; Result is ResultRec).