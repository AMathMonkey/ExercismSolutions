class Etl
  @transform: (legacy) ->
    result = {}
    for k, v of legacy
      kInt = parseInt(k, 10)
      result[s.toLowerCase()] = kInt for s in v
    result

module.exports = Etl
