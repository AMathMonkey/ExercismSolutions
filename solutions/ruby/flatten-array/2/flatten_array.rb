module FlattenArray
  def self.flatten(arr)
    Enumerator.new do |y|
      arr.each do |elem|
        if elem.is_a?(Array)
          flatten(elem).each {y << _1}
        elsif elem
          y << elem
        end
      end
    end.to_a
  end
end
