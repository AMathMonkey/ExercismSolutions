square(SquareNumber, Value) :-
    between(1, 64, SquareNumber) -> Value is 1 << (SquareNumber - 1).

total(Value) :-
    findall(N, between(1, 64, N), Nums),
    maplist(square, Nums, Squares),
    sum_list(Squares, Value).
