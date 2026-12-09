collatz_steps(1, 0) :- !.
collatz_steps(N, Steps) :-
    N > 0,
    (
        mod(N, 2) =:= 0 -> NewN is N // 2
    ;   NewN is 3 * N + 1
    ),
    collatz_steps(NewN, StepsRec),
    Steps is StepsRec + 1,
    !.
