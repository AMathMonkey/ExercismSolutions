include std/text.e
include std/types.e

public function hey(sequence s)
  s = trim(s)
  if length(s) = 0 then return "Fine. Be that way!" end if
  integer question = s[$] = '?'
  integer yelling = all_caps(s)
  if question and yelling then return "Calm down, I know what I'm doing!"
  elsif question then return "Sure."
  elsif yelling then return "Whoa, chill out!"
  else return "Whatever." end if
end function

function all_caps(sequence s)
  integer alpha = 0
  for i = 1 to length(s) do
    if t_alpha(s[i]) then 
      alpha = 1
      if not t_upper(s[i]) then return 0 end if
    end if
  end for
  return alpha
end function
