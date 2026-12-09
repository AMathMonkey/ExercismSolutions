class WordCount
  constructor: (sentence) ->
    @counts = new Map()
    for w in sentence.toLowerCase().match(/[a-z\d](?:[a-z\d']?[a-z\d])*/g) ? []
      @counts.set(w, (@counts.get(w) ? 0) + 1)
    
  count: -> Object.fromEntries(@counts)
    
module.exports = WordCount
