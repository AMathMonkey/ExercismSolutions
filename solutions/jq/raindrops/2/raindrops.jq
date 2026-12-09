[
  [3, "Pling"],
  [5, "Plang"],
  [7, "Plong"]
] as $mappings |
.number as $n |
$mappings | map(select($n % .[0] == 0) | .[1]) |
join("") | if . == "" then $n end
