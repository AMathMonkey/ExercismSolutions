class RnaTranscription
  constructor: (dna) ->
    @rnaArray = for c from dna 
      switch c
        when 'G' then 'C'
        when 'C' then 'G'
        when 'T' then 'A'
        when 'A' then 'U'
  toRna: -> @rnaArray.join('')

module.exports = RnaTranscription
