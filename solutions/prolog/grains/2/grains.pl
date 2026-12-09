square(SquareNumber, Value) :-
    between(1, 64, SquareNumber) -> 
    Value is 2 ^ (SquareNumber - 1).

total(Value) :-
    numlist(1, 64, Nums) ->
    maplist(square, Nums, Squares) ->
    sum_list(Squares, Value).
