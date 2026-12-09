USING: kernel math sequences.extras sets ;
IN: allergies

CONSTANT: all-allergens { "eggs" "peanuts" "shellfish" "strawberries" "tomatoes" "chocolate" "pollen" "cats" }

:: allergens ( score -- set )
    all-allergens [ nip score swap bit? ] filter-index fast-set ;

: allergic-to ( score item -- ? )
    swap allergens in? ;
