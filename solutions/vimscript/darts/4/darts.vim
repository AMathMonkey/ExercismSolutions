vim9script

def g:Darts(x: any, y: any): number
  return Darts(x + 0.0, y + 0.0)
enddef

def Darts(x: float, y: float): number
  var dist = sqrt(x * x + y * y)
  if dist > 10
    return 0
  elseif dist > 5
    return 1
  elseif dist > 1
    return 5
  else
    return 10
  endif
enddef
