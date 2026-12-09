.dice as $dice | .category |
if . == "ones" then [($dice[] | select(. == 1)), 0] | add
elif . == "twos" then [($dice[] | select(. == 2)), 0] | add 
elif . == "threes" then [($dice[] | select(. == 3)), 0] | add
elif . == "fours" then [($dice[] | select(. == 4)), 0] | add
elif . == "fives" then [($dice[] | select(. == 5)), 0] | add
elif . == "sixes" then [($dice[] | select(. == 6)), 0] | add
elif . == "full house" then 
  ($dice | select((unique | length == 2) and (sort | .[0] == .[1] and .[3] == .[4])) | add) // 0
elif . == "little straight" then 
  ($dice | select(sort == [1, 2, 3, 4, 5]) | 30) // 0
elif . == "big straight" then
  ($dice | select(sort == [2, 3, 4, 5, 6]) | 30) // 0
elif . == "four of a kind" then 
  $dice | sort | first(.[0:4], .[1:5] | select(unique | length == 1) | add) // 0 
elif . == "yacht" then
  ($dice | select(unique | length == 1) | 50) // 0
elif . == "choice" then $dice | add
end
