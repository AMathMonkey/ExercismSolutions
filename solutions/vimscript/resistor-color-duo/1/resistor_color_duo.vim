vim9script

var COLORS = ['black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white']

def g:Value(colors: list<string>): number
  return 10 * index(COLORS, colors[0]) + index(COLORS, colors[1])
enddef
