class Isogram
  def self.isogram?(phrase)
    arr = phrase.downcase.chars.select{|c| c =~ /[a-z]/}
    arr.length == arr.uniq.length
  end
end