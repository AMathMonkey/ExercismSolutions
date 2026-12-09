(.subject | ascii_downcase) as $lower |
($lower / "" | sort) as $sorted |
.candidates | map(select(
  ascii_downcase as $cLower | 
  $cLower != $lower and ($cLower / "" | sort) == $sorted))
