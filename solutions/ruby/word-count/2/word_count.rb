class Phrase
  def initialize(phrase)
    @phrase = phrase.downcase
  end

  def word_count
    @phrase.scan(/\w(?:'?\w)*/).tally
  end
end
