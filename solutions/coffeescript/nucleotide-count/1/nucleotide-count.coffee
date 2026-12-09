class NucleotideCount
  constructor: (s) ->
    @counts = new Map([['A', 0], ['C', 0], ['G', 0], ['T', 0]])
    for c from s 
      prev = @counts.get(c)
      throw new Error 'Invalid nucleotide strand' unless prev?
      @counts.set(c, prev + 1)
    # I prefer maps to objects, but the tests require an object, so, appease the tests
    @nucleotideCounts = Object.fromEntries(@counts)

  count: (n) ->
    ret = @counts.get(n)
    throw new Error 'Invalid nucleotide' unless ret?
    ret

module.exports = NucleotideCount
