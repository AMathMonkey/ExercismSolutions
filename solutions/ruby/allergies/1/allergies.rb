class Allergies

  ALL = %w[eggs peanuts shellfish strawberries tomatoes chocolate pollen cats]
  
  attr_reader :list
  
  def initialize(score)
    @list = ALL.filter.with_index do |_a, i|
      score[i] == 1
    end.freeze
  end

  def allergic_to?(...)
    @list.include?(...)
  end
  
end
