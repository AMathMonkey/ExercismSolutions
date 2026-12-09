def primes($n; $i; $acc):
  if $n <= 1 then $acc 
  elif $n % $i == 0 then primes($n / $i; 2; $acc + [$i])
  else primes($n; $i + 1; $acc) end;

primes(.value; 2; [])
