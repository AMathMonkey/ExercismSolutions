USING: kernel sequences math math.functions math.order combinators ;
IN: all-your-base

: to-base10 ( input-base digits -- n )
    reverse [ ^ * ] with map-index sum ;

: to-baseN ( n base -- digits )
     1 [ [ pick > ] 1check ] [ over * ] until over /i
     [ [ 0 > ] 1check ] [ 
       { [ nip mod ] [ drop nip ] [ swap /i nip ] [ nip /i ] } 3cleave 
     ] produce 3nip 
     [ { 0 } clone ] [ ] if-empty ;

:: rebase ( digits input-base output-base -- digits' )
    input-base 2 < [ "input base must be >= 2" throw ] when
    output-base 2 < [ "output base must be >= 2" throw ] when 
    digits [ 0 input-base 1 - between? ] all? 
    [ "all digits must satisfy 0 <= d < input base" throw ] unless
    input-base digits to-base10
    output-base to-baseN ;
    