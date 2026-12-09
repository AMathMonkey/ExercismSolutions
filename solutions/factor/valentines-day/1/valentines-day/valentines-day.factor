USING: kernel math combinators sequences arrays ;
IN: valentines-day

SYMBOLS: yes no maybe
    korean turkish
    crime horror romance thriller
    board-game chill movie restaurant walk ;

: rate-restaurant ( cuisine -- approval )
    {
      { korean [ yes ] }
      { turkish [ maybe ] }
    } case ;

: rate-movie ( genre -- approval )
    {
      { romance [ yes ] }
      [ drop no ]
    } case ;

: rate-walk ( km -- approval )
    {
      { [ [ 11 > ] 1check ] [ drop yes ] }
      { [ [ [ 6 > ] [ 11 < ] bi and ] 1check ] [ drop maybe ] }
      [ drop no ]
    } cond ;

: rate-activity ( activity -- approval )
    dup first {
      { board-game [ drop no ] }
      { chill [ drop no ] }
      { movie [ second rate-movie ] }
      { restaurant [ second rate-restaurant ] }
      { walk [ second rate-walk ] }
    } case ;

: approval-counts ( activities -- counts )
    [ 0 0 0 ] dip
    [
      rate-activity {
        { yes [ [ 1 + ] 2dip ] }
        { maybe [ [ 1 + ] dip  ] }
        { no [ 1 + ] }
      } case
    ] each 
    3array ;
