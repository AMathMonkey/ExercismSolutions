USING: kernel math math.combinatorics sequences sequences.extras accessors ;
IN: knapsack

TUPLE: item weight value ;

:: maximum-value ( max-weight items -- value )
    items [
        0 :> weight-sum! 
        [ weight>> weight-sum + dup weight-sum! max-weight <= ] take-while
        [ value>> ] map sum
    ] map-permutations maximum ;
