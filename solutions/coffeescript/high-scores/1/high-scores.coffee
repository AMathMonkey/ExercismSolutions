class HighScores
  constructor: (scores) -> @scores = scores

  latest: -> @scores[@scores.length - 1]

  personalBest: -> Math.max @scores...

  personalTopThree: ->
    sorted = ([@scores...].sort (a, b) -> b - a).slice 0, 3

module.exports = HighScores
