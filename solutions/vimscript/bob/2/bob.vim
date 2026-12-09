vim9script

def g:Response(remark: string): string
  var trimmed = trim(remark)
  if trimmed == ''
    return 'Fine. Be that way!'
  endif
  var question = trimmed =~# '?$'
  var yelling = trimmed =~# '[A-Z]' && !(trimmed =~# '[a-z]')
  if question && yelling
    return 'Calm down, I know what I''m doing!'
  elseif question
    return 'Sure.'
  elseif yelling
    return 'Whoa, chill out!'
  else
    return 'Whatever.'
  endif
enddef
