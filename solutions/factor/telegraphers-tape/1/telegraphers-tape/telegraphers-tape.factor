USING: destructors io kernel accessors sets ;
IN: telegraphers-tape

TUPLE: tape < disposable wire ;

: <tape> ( wire -- tape )
    tape new-disposable swap >>wire ;

INSTANCE: tape input-stream

M: tape stream-read1 
    wire>> [ stream-read1 dup [ ".- " in? ] [ t ] if* ] curry [ drop ] until ;

M: tape stream-element-type 
    wire>> stream-element-type ;

M: tape dispose* 
    wire>> dispose ;
