vim9script
#
# We are going to do the Transform step of an Extract-Transform-Load.
#
# Example:
#
#   :echo Transform({'1': ['A', 'B'], '2': ['C']})
#   {'a': 1, 'b': 1, 'c': 2}
#
def g:Transform(scores: dict<list<string>>): dict<number>
  var result = {}
  for [score_str, letters] in items(scores)
    var score = str2nr(score_str)
    for letter in letters
      result[tolower(letter)] = score
    endfor
  endfor
  return result
enddef
