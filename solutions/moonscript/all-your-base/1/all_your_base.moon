to_base10 = (in_base, digits) ->
  sum = 0
  for i, d in ipairs digits
    error 'all digits must satisfy 0 <= d < input base' if d < 0 or d >= in_base
    sum += d * in_base ^ (#digits - i)
  sum

to_baseN = (out_base, base10) ->
  rev = while base10 > 0
    temp = base10 % out_base
    base10 = base10 // out_base
    temp
  [rev[i] for i = #rev, 1, -1]

{
  rebase: ({:in_base, :out_base, :digits}) ->
    error 'input base must be >= 2' unless in_base >= 2
    error 'output base must be >= 2' unless out_base >= 2
    res = to_baseN out_base, to_base10 in_base, digits
    if #res == 0 then {0} else res
}
