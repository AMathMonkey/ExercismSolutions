{"{": "}", "[": "]", "(": ")"} as $opening |
($opening | values) as $closing |
def recur($stack):
  if length == 0 then ($stack | length) == 0
  else
    .[0:1] as $first |
    .[1:] as $rest |
    if $first | in($opening) then $rest | recur($stack + [$opening[$first]])
    elif $closing | any(. == $first) then 
      if $stack[-1] == $first then $rest | recur($stack[:-1])
      else false end
    else $rest | recur($stack) end
  end
;
.value | recur([])
