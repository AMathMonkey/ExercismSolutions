let find arr v =
  let rec helper left right =
    if left > right then Result.error "value not in array"
    else let middle = left + (right - left) / 2 in
      if arr.(middle) = v then Result.ok middle
      else if arr.(middle) < v then helper (middle + 1) right
      else helper left (middle - 1) 
  in helper 0 (Array.length arr - 1)