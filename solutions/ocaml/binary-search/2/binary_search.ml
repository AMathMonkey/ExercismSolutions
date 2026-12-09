let find arr v =
  let rec helper left right =
    if left > right then Error "value not in array"
    else 
      let middle = left + (right - left) / 2 in
      let midv = arr.(middle) in
      if midv = v then Ok middle
      else if midv < v then helper (middle + 1) right
      else helper left (middle - 1) 
  in helper 0 (Array.length arr - 1)
  