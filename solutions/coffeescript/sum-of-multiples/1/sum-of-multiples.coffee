class SumOfMultiples
  @sum: (factors, limit) ->
    gen = () ->
      for f in factors
        yield m for m in [f...limit] by f
    Array.from(new Set(gen())).reduce(
      (acc, i) -> i + acc
      0)

module.exports = SumOfMultiples
