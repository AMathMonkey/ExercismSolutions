count_eggs = (num) ->
  res = 0
  while num > 0
    res += num & 1
    num >>= 1
  res

count_eggs
