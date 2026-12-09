def rotate_one($shift): 
  (. >= "A" and . <= "Z") as $upper |
  (. >= "a" and . <= "z") as $lower |
  if $upper or $lower then
    (if $upper then "A" else "a" end | explode[0]) as $base |
    [(explode[0] - $base + $shift) % 26 + $base] | implode
  end 
;
.shiftKey as $shift |
.text / "" | map(rotate_one($shift)) | join("")
