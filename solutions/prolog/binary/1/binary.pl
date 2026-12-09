binary(Str, Dec) :-
    string_chars(Str, Chars),
    reverse(Chars, CharsRev),
    binary(CharsRev, 1, Dec).

binary([], _, 0).
binary([Char | Rest], Place, Result) :-
    NewPlace is Place * 2,
    binary(Rest, NewPlace, ResultRec),
    (
        Char = '0' -> Result is ResultRec
    ;   Char = '1' -> Result is Place + ResultRec
    ).