module TwoBucket exposing (BucketNumber(..), measure)
import Set

type BucketNumber
    = One
    | Two


type alias State =
    { moves : Int, bucketOne : Int, bucketTwo : Int }


measure : Int -> Int -> Int -> BucketNumber -> Maybe State
measure bucketOneSize bucketTwoSize goal startBucket =
    if goal > bucketOneSize && goal > bucketTwoSize then Nothing
    else
        let (startCapacity, otherCapacity) = if startBucket == One then (bucketOneSize, bucketTwoSize) else (bucketTwoSize, bucketOneSize)
        in if goal == 0 then solution 0 goal 0 startBucket
        else if otherCapacity == goal then solution 2 goal startCapacity (oppositeBucket startBucket)
        else recurse startCapacity otherCapacity 0 0 0 startBucket goal Set.empty

recurse startCapacity otherCapacity action start other startBucket goal cycles =
    if goal == start then solution action goal other startBucket
    else if goal == other then solution action goal start (oppositeBucket startBucket)
    else 
        let 
            key = (String.fromInt start) ++ " " ++ (String.fromInt other)
            newCycles = Set.insert key cycles 
            newAction = action + 1 in
        if Set.member key cycles then Nothing
        else if start == 0 then recurse startCapacity otherCapacity newAction startCapacity other startBucket goal newCycles
        else if other == otherCapacity then recurse startCapacity otherCapacity newAction start 0 startBucket goal newCycles
        else let toPour = min start (otherCapacity - other) in
            recurse startCapacity otherCapacity newAction (start - toPour) (other + toPour) startBucket goal newCycles

solution : Int -> Int -> Int -> BucketNumber -> Maybe State
solution moves goal other whichBucket =
    case whichBucket of
        One -> Just {moves = moves, bucketOne = goal, bucketTwo = other}
        Two -> Just {moves = moves, bucketTwo = goal, bucketOne = other}

oppositeBucket b =
    case b of
        One -> Two
        Two -> One
