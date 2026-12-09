. / "" |
try reduce reverse[] as $c ({sum: 0, odd: true, digits: 0};
  if $c != " " then
    . as $acc |
    try ($c | tonumber) catch (false | error) as $d |
    $acc |
    .odd |= not |
    .digits += 1 |
    .sum += ($d * if $acc.odd then 1 else 2 end | if . > 9 then . - 9 end)
  end
) catch if . != false then error end |
. and .digits > 1 and .sum % 10 == 0
