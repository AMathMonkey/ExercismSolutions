class PerfectNumbers
  @aliquot: (n) ->
    sum = 0
    sum += i for i in [1...n] when n % i is 0
    sum
    
  @classify: (number) ->
    throw new Error 'Classification is only possible for positive integers.' if number < 1
    a = @aliquot(number)
    switch
      when a is number then 'perfect'
      when a < number then 'deficient'
      else 'abundant'
      
module.exports = PerfectNumbers
