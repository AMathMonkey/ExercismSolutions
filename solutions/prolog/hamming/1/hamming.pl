hamming_distance([], [], 0).
hamming_distance([C1 | Rest1], [C2 | Rest2], Dist) :- 
    hamming_distance(Rest1, Rest2, Temp),
    (C1 =:= C2 -> Dist is Temp; Dist is Temp + 1).
hamming_distance(S1, S2, Dist) :-
    string_codes(S1, L1),
    string_codes(S2, L2),
    same_length(L1, L2),
    hamming_distance(L1, L2, Dist).
