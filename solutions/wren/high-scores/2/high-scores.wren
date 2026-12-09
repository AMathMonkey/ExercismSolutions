class HighScores {
  construct new(scores) {
    _scores = scores.toList
    _top = _scores.toList.sort{|a, b| a > b }
    if (_top.count > 3) { _top = _top[0..2] }
  }
  scores { _scores }
  latest { _scores[-1] }
  personalBest { _top[0] }
  personalTopThree { _top }
}
