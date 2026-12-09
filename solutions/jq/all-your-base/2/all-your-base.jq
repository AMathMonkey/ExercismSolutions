.inputBase as $inputBase |
.outputBase as $outputBase |
if $inputBase < 2 then "input base must be >= 2" | halt_error end |
if $outputBase < 2 then "output base must be >= 2" | halt_error end |
.digits | reverse | [ 
  to_entries[] |
  if (.value < 0) or (.value >= $inputBase) then "all digits must satisfy 0 <= d < input base" | halt_error end |
  pow($inputBase; .key) * .value
] | {n: add} | [
  while(
    .n > 0 or (.n == 0 and .dig > 0);
    {n: .n / $outputBase | floor, dig: .n % $outputBase}
  ) | .dig // empty
] | reverse | if isempty(.[]) then [0] end
