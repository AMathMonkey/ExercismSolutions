USING: kernel combinators accessors math math.constants math.functions namespaces ;
IN: bering-bearings

TUPLE: cardinal direction ;
TUPLE: polar magnitude bearing ;
TUPLE: relative distance bearing ;

SYMBOLS: north east south west ahead starboard behind port ;
SYMBOL: heading

GENERIC: >cartesian ( direction -- x y ) 
GENERIC: flip ( direction -- direction' )

M: cardinal >cartesian
    direction>> {
      { north [ 0 1 ] }
      { east [ 1 0 ] }
      { south [ 0 -1 ] }
      { west [ -1 0 ] }
    } case ;

M: polar >cartesian
    [ magnitude>> ] [ bearing>> pi * 180 / ] bi 
    [ sin ] [ cos ] bi 
    rot [ * ] curry bi@ ;

M: relative >cartesian
    [ distance>> ] [ bearing>> { 
      { ahead [ 0 ] } 
      { starboard [ 90 ] } 
      { behind [ 180 ] } 
      { port [ 270 ] } 
    } case heading get + ] bi 
    polar boa >cartesian ;

M: cardinal flip
    [ {
      { north [ south ] }
      { south [ north ] }
      { east [ west ] }
      { west [ east ] }
    } case ] change-direction ;

M: polar flip
    [ 180 + 360 mod ] change-bearing ;

M: relative flip
    [ { 
      { ahead [ behind ] }
      { behind [ ahead ] }
      { port [ starboard ] }
      { starboard [ port ] }
    } case ] change-bearing ;

: add-bearings ( a b -- x y )
    [ >cartesian ] bi@ swapd + [ + ] dip ;
