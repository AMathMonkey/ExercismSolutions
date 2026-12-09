class Sieve
  @primes: (limit) ->
    marked = (false for _ in [0..limit])
    for i in [2..limit] by 1
      continue if marked[i]
      marked[j] = true for j in [i*2..limit] by i
    i for i in [2..limit] by 1 when not marked[i]

module.exports = Sieve
