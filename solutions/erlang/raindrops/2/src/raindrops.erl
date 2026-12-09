-module(raindrops).

-export([convert/1]).

convert(Number) -> 
    Mappings = [{3, "Pling"}, {5, "Plang"}, {7, "Plong"}],
    Result = lists:concat([S || {N, S} <- Mappings, Number rem N == 0]),
    if 
        Result == [] -> integer_to_list(Number);
        true -> Result
    end.