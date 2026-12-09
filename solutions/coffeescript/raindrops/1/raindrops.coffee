class Raindrops
  @MAPPINGS = [
    [3, 'Pling'],
    [5, 'Plang'],
    [7, 'Plong'],
  ]
  
  @convert: (number) ->
    (s for [n, s] in @MAPPINGS when number % n == 0).join('') or number.toString()

module.exports = Raindrops
