USING: kernel math math.parser formatting splitting sequences ;
IN: clock

DEFER: (number>clock)

: (clock>number) ( clock -- n )
    ":" split [ string>number ] map first2 [ 60 * ] dip + ;

: (number>clock) ( n -- clock )
    1440 rem [ 60 /i ] [ 60 rem ] bi "%02d:%02d" sprintf ;

: <clock> ( hour minute -- str )
    [ 60 * ] dip + (number>clock) ;

: add-minutes ( clock minutes -- clock' )
    [ (clock>number) ] dip + (number>clock) ;

: subtract-minutes ( clock minutes -- clock' )
    neg add-minutes ;

: clock= ( clock1 clock2 -- ? )
    = ;
