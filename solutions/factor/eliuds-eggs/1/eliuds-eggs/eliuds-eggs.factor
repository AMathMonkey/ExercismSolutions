USING: kernel math ;
IN: eliuds-eggs

:: egg-count ( n -- count )
    0 :> sum!
    n
    [ [ 0 > ] 1check ] 
    [ [ 1 bitand sum + sum! ] [ -1 shift ] bi ] 
    while
    drop sum ;
