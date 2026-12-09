-module(list_ops).

-export([append/2, concat/1, filter/2, length/1, map/2, foldl/3, foldr/3,
	 reverse/1]).

append(List1, List2) -> List1 ++ List2.

concat(List) -> foldr(fun append/2, [], List).

filter(Function, List) -> filter(Function, List, []).

filter(_, [], Acc) -> reverse(Acc);
filter(Func, [E | Rest], Acc) ->
    case Func(E) of
        true -> filter(Func, Rest, [E | Acc]);
        false -> filter(Func, Rest, Acc)
    end.

length(List) -> length(List, 0).

length([], Acc) -> Acc;
length([_ | Rest], Acc) -> length(Rest, Acc + 1).

map(Function, List) -> map(Function, List, []).

map(_, [], Acc) -> reverse(Acc);
map(Func, [E | Rest], Acc) -> map(Func, Rest, [Func(E) | Acc]).

foldl(_, Start, []) -> Start;
foldl(Function, Start, [E | Rest]) -> foldl(Function, Function(E, Start), Rest).

foldr(_, Start, []) -> Start;
foldr(Function, Start, [E | Rest]) -> Function(E, foldr(Function, Start, Rest)).

reverse(List) -> foldl(fun (E, Acc) -> [E | Acc] end, [], List).
