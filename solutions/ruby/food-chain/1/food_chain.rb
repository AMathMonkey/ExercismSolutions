module FoodChain
  @animals = %w(fly spider bird cat dog goat cow horse)
  @rhymes = [
    "I don't know why she swallowed the fly. Perhaps she'll die.",
    "It wriggled and jiggled and tickled inside her.",
    "How absurd to swallow a bird!",
    "Imagine that, to swallow a cat!",
    "What a hog, to swallow a dog!",
    "Just opened her throat and swallowed a goat!",
    "I don't know how she swallowed a cow!",
    "She's dead, of course!",
  ]

  def self.verse v
    first_animal = @animals[v]
    result = [
      "I know an old lady who swallowed a #{first_animal}.",
      @rhymes[v],
    ]
    unless [0, 7].include?(v)
      v.step(1, -1) do |i|
        a2 = @animals[i - 1]
        a2 += " that wriggled and jiggled and tickled inside her" if a2 == "spider"
        result << "She swallowed the #{@animals[i]} to catch the #{a2}."
      end
      result << @rhymes[0]
    end
    result.join("\n")
  end
  
  def self.song
    8.times.collect {|i| verse(i)}.join("\n\n") + "\n"
  end
end
