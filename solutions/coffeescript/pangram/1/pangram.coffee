class Pangram
  @isPangram: (sentence) ->
    new Set(sentence.toLowerCase().match(/[a-z]/g)).size is 26

module.exports = Pangram
