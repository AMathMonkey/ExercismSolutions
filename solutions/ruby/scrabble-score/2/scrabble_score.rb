class Scrabble
  MAPPINGS = {}
  'AEIOULNRST'.each_char {MAPPINGS[_1] = 1}
  'DG'.each_char {MAPPINGS[_1] = 2}
  'BCMP'.each_char {MAPPINGS[_1] = 3}
  'FHVWY'.each_char {MAPPINGS[_1] = 4}
  MAPPINGS['K'] = 5
  'JX'.each_char {MAPPINGS[_1] = 8}
  'QZ'.each_char {MAPPINGS[_1] = 10}

  def initialize(word)
    @word = word.upcase
  end

  def score
    @word.each_char.sum {MAPPINGS[_1]}
  end
end
