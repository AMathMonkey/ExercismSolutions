vim9script
#
# Given a list and a predicate working on each element, returns a new list
# of those elements satisfying the predicate
#
def g:Keep(list: list<any>, Predicate: func(any): bool): list<any>
  var res = []
  for item in list
    if Predicate(item)
      add(res, item)
    endif
  endfor
  return res
enddef

#
# Given a list and a predicate working on each element, returns a new list
# of those elements not satisfying the predicate
#
def g:Discard(list: list<any>, Predicate: func(any): bool): list<any>
  return g:Keep(list, (x) => !Predicate(x))
enddef
