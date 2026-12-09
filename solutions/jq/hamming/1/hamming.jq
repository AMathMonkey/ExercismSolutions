if (.strand1 | length) != (.strand2 | length) then "strands must be of equal length" | halt_error
else
  . as $in |
  reduce range(0; .strand1 | length) as $i (0; if $in.strand1[$i:$i+1] != $in.strand2[$i:$i+1] then . += 1 end) 
end
