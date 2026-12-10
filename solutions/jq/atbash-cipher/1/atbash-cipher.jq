def code($char): 
  $char | explode[0] 
;

def encode_one:
  if test("[a-z]") then
    [code("z") - code(.) + code("a")] | implode
  end
;

if .property == "encode" then
  .input.phrase | ascii_downcase |
  [match("[a-z0-9]"; "g").string | encode_one] | join("") |
  [match(".{1,5}"; "g").string] | join(" ")
elif .property == "decode" then
  .input.phrase | [match("[a-z0-9]"; "g").string | encode_one] | join("")
end
