reduce (.strand | split("") | .[]) as $c (
  {A: 0, C: 0, G: 0, T: 0};
  if has($c) then .[$c] += 1 else "Invalid nucleotide in strand" | halt_error end)
