class Acronym
  @abbreviate: (phrase) ->
    words = (/[A-Za-z]/.exec(word) for word in phrase.split /[\s-]/)
    (do match[0].toUpperCase for match in words when match).join ''
    
module.exports = Acronym
