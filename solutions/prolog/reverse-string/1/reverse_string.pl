string_reverse(S, Reversed) :-
    string_chars(S, Chars),
    reverse(Chars, CharsRev),
    string_chars(Reversed, CharsRev).
