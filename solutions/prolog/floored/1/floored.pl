floor(Name, Floor) :-
    solve(Floors),
    nth1(Floor, Floors, Name).

solve(Floors) :-
    length(Floors, 5),
    member(amara, Floors),
    member(bjorn, Floors),
    member(cora, Floors),
    member(dale, Floors),
    member(emiko, Floors),
    not(nth1(5, Floors, amara)),   
    not(nth1(1, Floors, bjorn)),    
    not(nth1(1, Floors, cora)),   
    not(nth1(5, Floors, cora)),
    nth1(D, Floors, dale),
    nth1(B, Floors, bjorn),
    D > B,
    nth1(E, Floors, emiko),
    nth1(C, Floors, cora),
    E + 1 =\= C,
    E - 1 =\= C,
    C + 1 =\= B,
    C - 1 =\= B,
    !.
