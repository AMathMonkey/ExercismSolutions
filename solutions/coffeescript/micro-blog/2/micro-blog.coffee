class Microblog
  @truncate: (phrase) -> Array.from(phrase)[0...5].join('')

module.exports = Microblog
