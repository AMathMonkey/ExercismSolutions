pascal(0, []).
pascal(N, Rows) :-
    pascal_reversed(N, RowsRev),
    reverse(RowsRev, Rows).

pascal_reversed(1, [[1]]).
pascal_reversed(N, Rows) :-
    N1 is N - 1,
    pascal_reversed(N1, RowsRec),
    RowsRec = [Prev | _],
    P1 = [0 | Prev],
    append([Prev, [0]], P2),
    maplist(plus, P1, P2, Next),
    Rows = [Next | RowsRec],
    !.
