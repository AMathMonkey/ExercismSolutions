vim9script

def g:Plants(diagram: string, student: string): list<string>
  var i = Student2nr(student) * 2
  return diagram->split("\n")
    ->mapnew((_i, row) => row[i : i + 1]->split('\zs')->mapnew((_j, c) => Char2plant(c)))
    ->flattennew(1)
enddef

def Student2nr(student: string): number
  return char2nr(student[0]) - char2nr('A')
enddef

def Char2plant(letter: string): string
  return {V: 'violets', C: 'clover', G: 'grass', R: 'radishes'}[letter]
enddef
