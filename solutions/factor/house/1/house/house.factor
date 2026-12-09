USING: kernel math sequences ranges pair-rocket splitting ;
IN: house

: verse ( n -- lines )
    1 - 
    {
        "lay in" => "house that Jack built."
        "ate" => "malt"
        "killed" => "rat"
        "worried" => "cat"
        "tossed" => "dog"
        "milked" => "cow with the crumpled horn"
        "kissed" => "maiden all forlorn"
        "married" => "man all tattered and torn"
        "woke" => "priest all shaven and shorn"
        "kept" => "rooster that crowed in the morn"
        "belonged to" => "farmer sowing his corn"
        f => "horse and the hound and the horn"
    }
    [ nth second "This is the " prepend ] 2keep
    swap [0..b) reverse 
    [ 
        swap nth 
        "that" prefix 
        "the" 2 rot insert-nth 
        join-words 
    ] with map 
    swap prefix join-words ;

: recite ( start end -- lines )
    [a..b] [ verse ] map ;
