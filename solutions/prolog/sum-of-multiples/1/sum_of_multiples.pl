sum_of_multiples(Factors, Limit, Sum) :-
    L1 is Limit - 1,
    sum_of_multiples(Factors, [], L1, Sum).

sum_of_multiples([], Set, _, Result) :-
    sort(Set, Uniq),
    sum_list(Uniq, Result).
sum_of_multiples([Factor | Rest], Set, Limit, Result) :-
    findall(N, (between(1, Limit, N), mod(N, Factor) =:= 0), Multiples),
    append([Set, Multiples], NewSet),
    sum_of_multiples(Rest, NewSet, Limit, Result).
