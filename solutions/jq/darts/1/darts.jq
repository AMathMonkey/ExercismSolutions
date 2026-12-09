hypot(.x; .y) as $dist |
if $dist > 10 then 0
elif $dist > 5 then 1
elif $dist > 1 then 5
else 10 end
