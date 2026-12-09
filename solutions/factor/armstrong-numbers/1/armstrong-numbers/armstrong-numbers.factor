USING: kernel math.functions math.parser sequences ;
IN: armstrong-numbers

: armstrong? ( n -- ? )
    [ >digits [ length ] [ [ over ^ ] map-sum nip ] bi ] keep = ;
