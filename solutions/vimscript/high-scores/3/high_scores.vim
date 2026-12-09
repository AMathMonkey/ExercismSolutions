vim9script

def g:HighScores(scores: list<number>): dict<any>
  return {
    Scores: (): list<number> => scores,
    Latest: (): number => scores[-1],
    PersonalBest: (): number => scores->reduce((acc, s) => s > acc ? s : acc, 0),
    PersonalTopThree: (): list<number> => {
      var sorted = scores->copy()->sort((s1, s2) => s1 < s2 ? 1 : -1)
      return sorted[ : 2]
    }
  }
enddef
