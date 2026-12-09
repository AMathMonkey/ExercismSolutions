function! HighScores(scores) abort
  let obj = {"scores": a:scores}
  let scores = a:scores
  
  function! obj.Scores() abort
    return self.scores
  endfunction
  
  function! obj.Latest() abort
    return self.scores[-1]
  endfunction

  function! obj.PersonalBest() abort
    return self.scores->reduce({acc, s -> s > acc ? s : acc}, 0)
  endfunction

  function obj.PersonalTopThree() abort
    let sorted = self.scores->copy()->sort({s1, s2 -> s1 < s2 ? 1 : -1})
    return sorted[:2]
  endfunction
  
  return obj
endfunction
