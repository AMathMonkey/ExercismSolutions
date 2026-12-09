class Acronym
  @abbreviate: (phrase) ->
    (for word in phrase.split /[\s-]/
      continue unless match = /[A-Z]/i.exec(word)
      do match[0].toUpperCase).join ''
    
module.exports = Acronym
