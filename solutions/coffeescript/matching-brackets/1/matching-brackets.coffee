MAPPINGS =
  '}': '{'
  ']': '['
  ')': '('

module.exports = class
  @isPaired: (value) ->
    stack = []
    for c in value.split('')
      switch c
        when '(', '{', '[' then stack.push(c)
        when ')', '}', ']' then return false if stack.pop() isnt MAPPINGS[c]
    stack.length is 0
