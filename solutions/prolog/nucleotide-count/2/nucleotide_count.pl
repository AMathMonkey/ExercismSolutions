nucleotide_count(Input, Counts) :-
    string_chars(Input, InList),
    count(InList, Counts).

count([], [('A', 0), ('C', 0), ('G', 0), ('T', 0)]).
count([First | Rest], [('A', As), ('C', Cs), ('G', Gs), ('T', Ts)]) :-
    count(Rest, [('A', As0), ('C', Cs0), ('G', Gs0), ('T', Ts0)]),
    (
        First = 'A', As is As0 + 1, Cs is Cs0, Gs is Gs0, Ts is Ts0
    ;   First = 'C', As is As0, Cs is Cs0 + 1, Gs is Gs0, Ts is Ts0
    ;   First = 'G', As is As0, Cs is Cs0, Gs is Gs0 + 1, Ts is Ts0
    ;   First = 'T', As is As0, Cs is Cs0, Gs is Gs0, Ts is Ts0 + 1
    ).