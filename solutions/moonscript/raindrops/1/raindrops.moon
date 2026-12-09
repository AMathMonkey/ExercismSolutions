MAPPINGS = {
  {3, 'Pling'},
  {5, 'Plang'},
  {7, 'Plong'},
}

raindrops = (num) ->
  res = ''
  for {n, s} in *MAPPINGS
    res ..= s if num % n == 0
  if #res == 0 then tostring(num) else res

raindrops
