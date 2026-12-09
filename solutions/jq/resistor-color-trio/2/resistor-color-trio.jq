[
  "black",
  "brown",
  "red",
  "orange",
  "yellow",
  "green",
  "blue",
  "violet",
  "grey",
  "white"
] as $ordering |
[
  [9, "giga"],
  [6, "mega"],
  [3, "kilo"]
] as $prefixes |
def solve:
  log10 as $log10 |
  first($prefixes[] | select($log10 >= .[0])) // [0, ""] as [$mag, $prefix] |
  . / pow(10; $mag) |
  { value: ., unit: "\($prefix)ohm\(select(. != 1) | "s")" }
;
.colors | map(. as $color | $ordering | index($color)) as [$d1, $d2, $zeroes] |
($d1 * 10 + $d2) * pow(10; $zeroes) | solve
