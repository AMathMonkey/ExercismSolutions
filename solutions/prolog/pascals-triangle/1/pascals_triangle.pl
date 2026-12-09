pascal(0, []).
pascal(1, [[1]]).
pascal(NumRows, Rows) :-
    RowMinus1 is NumRows - 1,
    pascal(RowMinus1, Rest),
    last(Rest, Prev),
    P1 = [0 | Prev],
    append([Prev, [0]], P2),
    maplist(plus, P1, P2, Next),
    append([Rest, [Next]], Rows),
    !.
