vim9script

def g:DifferenceOfSquares(number: number): number
  return g:SquareOfSum(number) - g:SumOfSquares(number)
enddef

def g:SquareOfSum(number: number): number
  return float2nr(pow(number * (number + 1) / 2, 2))
enddef

def g:SumOfSquares(number: number): number
  return number * (number + 1) * (2 * number + 1) / 6
enddef
