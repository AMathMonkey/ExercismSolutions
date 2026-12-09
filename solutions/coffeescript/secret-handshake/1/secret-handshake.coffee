ACTIONS = [
  'wink'
  'double blink'
  'close your eyes'
  'jump'
]

class SecretHandshake
  @commands: (number) ->
    res = (a for a, i in ACTIONS when number & (1 << i))
    res.reverse() if number & (1 << ACTIONS.length)
    res
    
module.exports = SecretHandshake
