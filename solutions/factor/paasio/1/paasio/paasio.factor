USING: destructors io kernel accessors math sequences ;
IN: paasio

TUPLE: metered-input < disposable stream { bytes initial: 0 } { ops initial: 0 } ;
TUPLE: metered-output < disposable stream { bytes initial: 0 } { ops initial: 0 } ;
INSTANCE: metered-input input-stream
INSTANCE: metered-output output-stream

: <metered-input> ( stream -- m )
    metered-input new-disposable swap >>stream ;
: <metered-output> ( stream -- m )
    metered-output new-disposable swap >>stream ;

M: metered-input stream-read1
    [ stream>> stream-read1 ]
    [ swap [ [ [ 1 + ] change-bytes ] when drop ] keep ] 
    [ [ 1 + ] change-ops drop ] 
    tri ;
M: metered-input stream-read-unsafe
    [ stream>> stream-read-unsafe ]
    [ 2nip dupd [ + ] with change-bytes drop ]
    [ 2nip [ 1 + ] change-ops drop ] 
    3tri ;
M: metered-input stream-element-type
    stream>> stream-element-type ;
M: metered-input dispose*
    stream>> dispose ;

M: metered-output stream-write1
    [ stream>> stream-write1 ]
    [ [ 1 + ] [ change-ops ] [ change-bytes ] 2bi 2drop ] 
    bi ;
M: metered-output stream-write
    [ stream>> stream-write ]
    [ [ length ] dip [ + ] with change-bytes drop ]
    [ nip [ 1 + ] change-ops drop ] 
    2tri ;
M: metered-output stream-flush
    stream>> stream-flush ;
M: metered-output dispose*
    stream>> dispose ;
