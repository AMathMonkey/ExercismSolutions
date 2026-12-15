.value as $target |
.array as $array |
[0, ($array | length)] |
until(type == "number" or .[0] >= .[1]; 
  (.[0] + (.[1] - .[0]) / 2 | floor) as $middle | 
  if $array[$middle] < $target then [$middle + 1, .[1]] 
  elif $array[$middle] > $target then [.[0], $middle]
  else $middle end
) |
(select(type != "number") | "value not in array" | halt_error), .
