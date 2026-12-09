class Phrase
  def initialize(phrase)
    @phrase = phrase.downcase
  end

  def word_count
    result = Hash.new(0)
    @phrase.scan(/\w(?:'?\w)*/) {|w| result[w] += 1}
    result
  end
end
