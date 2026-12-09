vim9script

def g:Find(list: list<number>, value: number): number
  var left = 0
  var right = len(list) - 1
  while left <= right
    var middle = left + (right - left) / 2
    if list[middle] < value
      left = middle + 1
    elseif list[middle] > value
      right = middle - 1
    else
      return middle
    endif
  endwhile
  throw 'value not in list'
enddef
