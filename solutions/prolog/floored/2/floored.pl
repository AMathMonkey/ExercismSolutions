floor(Name, Floor) :-
    solve(Floors),
    nth1(Floor, Floors, Name).

solve(Floors) :-
    length(Floors, 5),
    nth1(A, Floors, amara),
    nth1(B, Floors, bjorn),
    nth1(C, Floors, cora),
    nth1(D, Floors, dale),
    nth1(E, Floors, emiko),
    A =\= 5,  
    B =\= 1,    
    C =\= 1,   
    C =\= 5,
    D > B,
    E + 1 =\= C,
    E - 1 =\= C,
    C + 1 =\= B,
    C - 1 =\= B,
    !.
