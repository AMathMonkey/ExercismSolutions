. / "" |
try reduce reverse[] as $c ({sum: 0, odd: true, digits: 0};
  if $c != " " then
    . as $acc |
    try ($c | tonumber) catch (false | error) as $d |
    $acc |
    .odd |= not |
    .digits += 1 |
    .sum += if $acc.odd then $d else $d * 2 as $d2 | if $d2 > 9 then $d2 - 9 else $d2 end end
  end
) catch . |
. and .digits > 1 and .sum % 10 == 0
