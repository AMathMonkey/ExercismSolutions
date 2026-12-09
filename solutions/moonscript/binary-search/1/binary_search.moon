{
  find: (list, target) ->
    left = 1
    right = #list
    while left <= right
      middle = left + (right - left) // 2
      return middle if list[middle] == target
      if list[middle] < target then left = middle + 1
      else right = middle - 1
    error 'value not in array'      
}
