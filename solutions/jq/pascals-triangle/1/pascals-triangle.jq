.count as $count |
if $count > 0 then
  [1] | [while(length <= $count; [[0] + ., . + [0]] | transpose | map(add))]
else [] end
