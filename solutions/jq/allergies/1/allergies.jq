["eggs", "peanuts", "shellfish", "strawberries", "tomatoes", "chocolate", "pollen", "cats"] as $allergies |
def recur($n; $i; $acc):
  if $n == 0 or $i == ($allergies | length) then $acc
  elif $n % 2 != 0 then recur(($n / 2) | floor; $i + 1; $acc + [$allergies[$i]])
  else recur($n / 2; $i + 1; $acc) end
;
recur(.input.score; 0; []) as $list |
if .property == "allergicTo" then
  .input.item | IN($list[])
elif .property == "list" then
  $list
end
