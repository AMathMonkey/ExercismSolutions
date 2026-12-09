class ArmstrongNumbers
  @isArmstrongNumber: (number) ->
    s = String(number)
    number == s.split('').reduce(((acc, d) -> acc + d ** s.length), 0)
    
module.exports = ArmstrongNumbers
