class ListOps
  @append: (list1, list2) -> [list1..., list2...]

  @concat: (lists) -> @foldl(lists, @append, [])

  @filter: (list, f) -> x for x in list when f(x)

  @mylength: (list) -> 
    result = 0
    result += 1 for x in list
    result

  @map: (list, fn) -> fn(x) for x in list

  @foldl: (list, fn, initial) -> 
    if list.length is 0 then initial
    else @foldl(list[1..], fn, fn(initial, list[0]))
    
  @foldr: (list, fn, initial) ->
    if list.length is 0 then initial
    else fn(@foldr(list[1..], fn, initial), list[0])

  @reverse: (list) -> list[i] for i in [list.length - 1 .. 0] by -1

module.exports = ListOps
