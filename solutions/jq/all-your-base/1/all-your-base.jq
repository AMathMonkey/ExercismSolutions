def base10_to_digits($n; $cols; $res): 
  if isempty($cols[]) then 
    $res
  else 
    base10_to_digits($n % $cols[0]; $cols[1:]; $res + [$n / $cols[0] | floor]) 
  end
;

.inputBase as $inputBase |
.outputBase as $outputBase |
if $inputBase < 2 then "input base must be >= 2" | halt_error end |
if $outputBase < 2 then "output base must be >= 2" | halt_error end |
.digits | reverse | [ 
  to_entries[] |
  if (.value < 0) or (.value >= $inputBase) then "all digits must satisfy 0 <= d < input base" | halt_error end |
  pow($inputBase; .key) * .value
] | add as $base10 |
(1 | [while(. <= $base10; . * $outputBase)] | reverse) as $columns |
base10_to_digits($base10; $columns; []) | if isempty(.[]) then [0] end
