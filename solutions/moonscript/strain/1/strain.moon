{
  keep: (list, predicate) ->
    [elem for elem in *list when predicate elem]
  
  discard: (list, predicate) ->
    [elem for elem in *list when not predicate elem]
}
