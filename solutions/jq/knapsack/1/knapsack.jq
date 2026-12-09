.maximumWeight as $maxWeight
| .items as $items
| def recur($weight; $pos):
    if $pos == ($items | length) then 0
    else
      $items[$pos] as $item
      | recur($weight; $pos + 1) as $r1
      | if $weight + $item.weight <= $maxWeight then
          [$r1, $item.value + recur($weight + $item.weight; $pos + 1)] | max
        else $r1 end
    end;
recur(0; 0)
