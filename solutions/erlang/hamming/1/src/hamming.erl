-module(hamming).

-export([distance/2]).

distance(Strand1, Strand2) when length(Strand1) /= length(Strand2) -> {error, badarg};
distance("", "") -> 0;
distance([First1 | Rest1], [First2 | Rest2]) -> 
    (if First1 == First2 -> 0; true -> 1 end) + distance(Rest1, Rest2).
