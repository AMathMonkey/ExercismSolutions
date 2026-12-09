.heyBob |
trim |
if length == 0 then "Fine. Be that way!"
else
  endswith("?") as $question |
  test("[A-Z]") and (test("[a-z]") | not) as $yelling |
  if $question and $yelling then "Calm down, I know what I'm doing!"
  elif $question then "Sure."
  elif $yelling then "Whoa, chill out!"
  else "Whatever." end
end
