.dice as $dice | .category |
if . == "ones" then $dice | map(select(. == 1)) | add // 0
elif . == "twos" then $dice | map(select(. == 2)) | add // 0
elif . == "threes" then $dice | map(select(. == 3)) | add // 0
elif . == "fours" then $dice | map(select(. == 4)) | add // 0
elif . == "fives" then $dice | map(select(. == 5)) | add // 0
elif . == "sixes" then $dice | map(select(. == 6)) | add // 0
elif . == "yacht" then
  if $dice | unique | length == 1 then 50 else 0 end
elif . == "choice" then $dice | add
elif . == "full house" then 
  $dice | if (unique | length == 2) and (sort | .[0] == .[1] and .[3] == .[4]) then add else 0 end
elif . == "little straight" then 
  if $dice | sort == [1, 2, 3, 4, 5] then 30 else 0 end
elif . == "big straight" then
  if $dice | sort == [2, 3, 4, 5, 6] then 30 else 0 end
elif . == "four of a kind" then 
  $dice | sort | first(.[0:4], .[1:5] | select(unique | length == 1) | add) // 0 
end
