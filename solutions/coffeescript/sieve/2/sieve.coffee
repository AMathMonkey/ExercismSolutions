class Sieve
  @primes: (limit) ->
    marked = (i < 2 for i in [0..limit])
    for m, i in marked
      marked[j] = true for j in [i*2..limit] by i unless m
    i for m, i in marked when not m

module.exports = Sieve
