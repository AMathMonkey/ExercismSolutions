USING: kernel math accessors combinators.short-circuit.smart ;
IN: triangle

TUPLE: triangle a b c ;

: <triangle> ( a b c -- triangle )
    triangle boa ;

: valid? ( triangle -- ? )
    {
      [ a>> 0 > ]
      [ b>> 0 > ]
      [ c>> 0 > ]
      [ [ a>> ] [ b>> ] [ c>> ] tri + < ] 
      [ [ b>> ] [ c>> ] [ a>> ] tri + < ] 
      [ [ c>> ] [ a>> ] [ b>> ] tri + < ]
    } && ;

: equilateral? ( triangle -- ? )
    { 
      [ valid? ] 
      [ [ a>> ] [ b>> ] bi = ] 
      [ [ b>> ] [ c>> ] bi = ]
    } && ;

: isosceles? ( triangle -- ? )
    { 
      [ valid? ] 
      [ 
        { 
          [ [ a>> ] [ b>> ] bi = ]
          [ [ b>> ] [ c>> ] bi = ]
          [ [ a>> ] [ c>> ] bi = ]
        } ||
      ]
    } && ;

: scalene? ( triangle -- ? )
    { 
      [ valid? ] 
      [ [ a>> ] [ b>> ] bi = not ]
      [ [ b>> ] [ c>> ] bi = not ]
      [ [ a>> ] [ c>> ] bi = not ]
    } && ;
