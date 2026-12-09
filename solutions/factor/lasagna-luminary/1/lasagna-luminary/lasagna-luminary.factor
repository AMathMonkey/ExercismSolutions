USING: kernel math combinators sequences assocs ;
IN: lasagna-luminary

:: cooking-status ( timer -- string )
    {
      { [ timer f = ] [ "You forgot to set the timer." ] }
      { [ timer zero? ] [ "Lasagna is done." ] }
      [ "Not done, please wait." ]
    } cond ;

:: preparation-time ( layers minutes-per-layer -- total )
    layers length minutes-per-layer * ;

:: quantities ( layers -- noodles sauce )
    layers [ "noodles" = ] count 50 *
    layers [ "sauce" = ] count 1/5 * ;

:: add-secret-ingredient ( friends-list my-list -- new-list )
    my-list friends-list last suffix ;

:: scale-recipe ( recipe portions -- new-recipe )
    recipe [| ing amt | ing amt portions * 2 / ] assoc-map ;
