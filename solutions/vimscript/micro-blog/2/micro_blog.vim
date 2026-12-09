vim9script
scriptencoding utf-8

def g:Truncate(string: string): string
  return strcharpart(string, 0, 5)
enddef
