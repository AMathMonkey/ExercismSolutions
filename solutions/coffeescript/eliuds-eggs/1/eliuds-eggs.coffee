class EliudsEggs
  @eggCount: (displayValue) ->
    if displayValue then (displayValue & 1) + @eggCount(displayValue >> 1)
    else 0

module.exports = EliudsEggs
