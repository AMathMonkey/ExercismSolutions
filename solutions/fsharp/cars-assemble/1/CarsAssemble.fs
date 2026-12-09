module CarsAssemble

let successRate (speed: int): float =
    if speed >= 10 then 0.77
    else if speed >= 9 then 0.8
    else if speed >= 5 then 0.9
    else if speed >= 1 then 1
    else 0

let productionRatePerHour (speed: int): float =
    float speed * successRate speed * 221.0

let workingItemsPerMinute (speed: int): int =
    int (productionRatePerHour speed / 60.0)
