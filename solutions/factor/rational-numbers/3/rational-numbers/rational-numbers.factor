USING: kernel math math.functions classes.tuple accessors sequences generalizations arrays ;
IN: rational-numbers

TUPLE: rat numerator denominator ;

: >rat ( pair -- rat )
    [ first2 gcd nip ] keep [ swap / ] with map!
    [ second 0 < ] [ [ neg ] map! ] 1when
    [ first 0 = ] [ 1 swap [ set-second ] keep ] 1when
    rat slots>tuple ;

: <rat> ( numerator denominator -- rat )
    2array >rat ;

: rat>pair ( rat -- pair )
    tuple>slots drop ;


: r+ ( a b -- c )
    [ rat>pair first2 ] bi@
    { [ 2nip * ] [ drop nipd * + ] [ nip nipd * ] } 4 ncleave
    <rat> ;
: r- ( a b -- c )
    [ neg ] change-numerator r+ ;
: r* ( a b -- c )
    [ rat>pair ] bi@ [ * ] 2map >rat ;
: r/ ( a b -- c )
    rat>pair reverse! >rat r* ;

: r-abs ( a -- |a| )
    rat>pair [ abs ] map! >rat ;

: r^ ( a n -- a^n )
    swap rat>pair [ swap ^ ] with map! >rat ;

: real^r ( x a -- y )
    [ numerator>> ^ ] keep denominator>> roots first ;
