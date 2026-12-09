public function squareOfSum(atom n)
  atom sum = n * (n + 1) / 2
  return sum * sum
end function

public function sumOfSquares(atom n)
  return n * (n + 1) * (2 * n + 1) / 6
end function

public function differenceOfSquares(atom n)
  return squareOfSum(n) - sumOfSquares(n)
end function
