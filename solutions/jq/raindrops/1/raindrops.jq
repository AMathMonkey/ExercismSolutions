[
  [3, "Pling"],
  [5, "Plang"],
  [7, "Plong"]
] as $mappings |
.number as $n |
$mappings | map(if $n % .[0] == 0 then .[1] else empty end) |
join("") | if . == "" then $n end
