"
" This function takes any remark and returns Bob's response.
"
function! Response(remark) abort
  let remark = trim(a:remark)
  if remark == ''
    return "Fine. Be that way!"
  endif
  let question = remark =~ '?$'
  let yelling = remark =~ '[A-Z]' && !(a:remark =~ '[a-z]')
  if question && yelling
    return "Calm down, I know what I'm doing!"
  elseif question
    return "Sure."
  elseif yelling
    return "Whoa, chill out!"
  else
    return "Whatever."
  endif
endfunction
