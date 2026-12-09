use_module(library(lists)).

adjacent(HA, HB, Houses) :- 
    nextto(HA, HB, Houses);
    nextto(HB, HA, Houses).

zebra_owner(Owner) :- 
    solve(Houses),
    member(house(_, Owner, zebra, _, _), Houses).

water_drinker(Drinker) :- 
    solve(Houses),
    member(house(_, Drinker, _, water, _), Houses).

solve(Houses) :-
    length(Houses, 5),
    member(house(red, englishman, _, _, _), Houses),
    member(house(_, spaniard, dog, _, _), Houses),
    member(house(green, _, _, coffee, _), Houses),
    member(house(_, ukrainian, _, tea, _), Houses),
    member(house(_, _, _, orange_juice, lucky_strike), Houses),
    member(house(_, japanese, _, _, parliaments), Houses),
    member(house(_, _, snails, _, old_gold), Houses),
    member(house(yellow, _, _, _, kools), Houses),
    nextto(house(ivory, _, _, _, _), house(green, _, _, _, _), Houses),
    nth1(1, Houses, house(_, norwegian, _, _, _)),
    nth1(3, Houses, house(_, _, _, milk, _)),
    adjacent(house(_, _, _, _, chesterfields), house(_, _, fox, _, _), Houses),
    adjacent(house(_, _, _, _, kools), house(_, _, horse, _, _), Houses),
    adjacent(house(_, norwegian, _, _, _), house(blue, _, _, _, _), Houses).
