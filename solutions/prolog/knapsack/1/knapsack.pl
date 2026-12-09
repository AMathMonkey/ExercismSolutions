maximum_value(Items, Capacity, Value) :-
    recurse(Capacity, 0, Items, Value),
    (Value > 0; length(Items, 0)),
    !.

recurse(_, _, [], 0).
recurse(Capacity, CurrWeight, [item(Weight, Value) | Rest], Result) :-
    recurse(Capacity, CurrWeight, Rest, RDrop),
    (    
        NewWeight is CurrWeight + Weight,
        NewWeight =< Capacity,
        recurse(Capacity, NewWeight, Rest, RKeepRec),
        RKeep is RKeepRec + Value,
        max_list([RDrop, RKeep], Result)
    ;   Result is RDrop
    ).
