USING: kernel math math.combinatorics math.order assocs sequences ;
IN: relative-distance

:: degree-of-separation ( family-tree person-a person-b -- n/f )
    H{ } clone :> degrees
    family-tree [| parent children |
        children parent prefix 2 all-unique-combinations [ first2 :> ( p1 p2 )
            p1 degrees [ [ H{ } clone ] unless* 1 p2 pick set-at ] change-at
            p2 degrees [ [ H{ } clone ] unless* 1 p1 pick set-at ] change-at
        ] each
    ] assoc-each
    -1 f :> ( prev-size! curr-size! )
    [ degrees 0 [ assoc-size + ] reduce-values dup curr-size! prev-size = ] [
        curr-size prev-size!
        degrees [| p1 distances | 
            distances [| p2 distance |
                p2 degrees at [| p3 distance2 | 
                    p1 p3 = [ p3 distances [ distance distance2 + swap [ dup ] unless* min ] change-at ] unless 
                ] assoc-each 
            ] assoc-each 
        ] assoc-each
    ] until
    person-b person-a degrees at at ;
