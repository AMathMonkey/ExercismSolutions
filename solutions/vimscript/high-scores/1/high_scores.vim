function! HighScores(scores) abort
  return {
    \"scores": a:scores,
    \"Scores": function("s:scores"),
    \"Latest": function("s:latest"), 
    \"PersonalBest": function("s:personalBest"),
    \"PersonalTopThree": function("s:personalTopThree"),
  \}
endfunction

function! s:scores() dict
  return self.scores
endfunction

function! s:latest() dict
  return self.scores[-1]
endfunction

function! s:personalBest() dict
  return self.scores->reduce({acc, s -> s > acc ? s : acc}, 0)
endfunction

function! s:personalTopThree() dict
  let sorted = self.scores->copy()->sort({s1, s2 -> s1 < s2 ? 1 : -1})
  return sorted[:2]
endfunction
