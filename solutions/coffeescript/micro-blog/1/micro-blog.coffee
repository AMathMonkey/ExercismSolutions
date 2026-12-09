class Microblog
  @truncate: (phrase) ->
    cs = Array.from(phrase)
    cs[0...Math.min(cs.length, 5)].join('')

module.exports = Microblog
