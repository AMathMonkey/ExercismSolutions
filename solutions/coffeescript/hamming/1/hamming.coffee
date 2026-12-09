class Hamming
  @distance: (strand1, strand2) ->
    if strand1.length isnt strand2.length
      throw new Error "strands must be of equal length"
    [0...strand1.length].reduce(
      (acc, i) -> acc + (strand1[i] isnt strand2[i])
      0
    )

module.exports = Hamming
