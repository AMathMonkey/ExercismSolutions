module FlattenArray
  def self.flatten(arr)
    Enumerator.new do |y|
      arr.each do |elem|
        next unless elem
        if Array === elem
          flatten(elem).each {y << _1}
        else
          y << elem
        end
      end
    end.to_a
  end
end
