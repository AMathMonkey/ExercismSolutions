-module(darts).

-export([score/2]).


score(X, Y) -> 
    Dist = math:sqrt(X * X + Y * Y),
    if
        Dist > 10 -> 0;
        Dist > 5 -> 1;
        Dist > 1 -> 5;
        true -> 10
    end.
