if .span < 0 then "span must not be negative" | halt_error end |
if .span > (.digits | length) then "span must not exceed string length" | halt_error end |
try (.digits / "" | map(tonumber)) catch ("digits input must only contain digits" | halt_error) as $arr |
.span as $span |
[range((.digits | length) - $span + 1) | $arr[. : . + $span] | reduce .[] as $d (1; . * $d)] | max
