module Pangram
  def self.pangram?(sentence)
    sentence.downcase.chars.grep(/[a-z]/).uniq.length == 26
  end
end
