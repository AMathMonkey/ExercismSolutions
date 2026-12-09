USING: kernel math math.functions sequences random sorting sequences.generalizations ;
IN: dnd-character

TUPLE: character strength dexterity constitution intelligence 
    wisdom charisma hitpoints ;

: modifier ( score -- n )
    10 - 2/ floor >integer ;

: ability ( -- score )
    4 [ 6 random 1 + ] replicate sort rest-slice sum ;

: <character> ( -- character )
    6 [ ability ] replicate 
    2 over nth modifier 10 + 
    [ 6 firstn ] dip character boa ;
