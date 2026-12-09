USING: kernel math splitting sequences math.parser ;
IN: matrix

: nth-row ( str n -- row )
    1 - swap "\n" split nth " " split [ string>number ] map ;

: nth-column ( str n -- column )
    1 - swap "\n" split [ " " split dupd nth string>number ] map nip ;
