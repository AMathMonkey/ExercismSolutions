USING: kernel math sequences arrays ranges ;
IN: list-ops

DEFER: list-concat
DEFER: list-reverse

: list-append ( seq1 seq2 -- seq )
    2array list-concat ;

: list-concat ( seqs -- seq )
    [ V{ } clone ] dip
    [ [ over push ] each ] each
    >array ;

:: select ( seq quot -- seq' )
    V{ } clone
    seq [| elem | elem quot call [ elem over push ] when ] each
    >array ; inline

:: collect ( seq quot -- seq' )
    V{ } clone
    seq [ quot call over push ] each 
    >array ; inline

:: foldl ( seq init quot -- result )
    init :> res!
    seq [ res swap quot call res! ] each
    res ; inline

: foldr ( seq init quot -- result )
    [ list-reverse ] 2dip foldl ; inline

: list-length ( seq -- n )
    0 swap [ drop 1 + ] each ;

:: list-reverse ( seq -- seq' )
    V{ } clone
    seq list-length 0 (a..b] [ seq nth over push ] each
    >array ;
