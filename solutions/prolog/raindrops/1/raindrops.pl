check(N, "Pling") :- mod(N, 3) =:= 0.
check(N, "Plang") :- mod(N, 5) =:= 0.
check(N, "Plong") :- mod(N, 7) =:= 0.

convert(N, Sounds) :-
    findall(F, check(N, F), Result),
    (
        length(Result, 0) -> number_string(N, Sounds)
    ;   atomics_to_string(Result, Sounds)
    ).
