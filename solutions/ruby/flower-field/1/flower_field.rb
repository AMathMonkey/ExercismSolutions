class FlowerField
  
  def self.annotate(input)
    res = input.map(&:clone)
    rows = input.length
    cols = input.empty? ? 0 : input[0].length
    rows.times do |i|
      cols.times do |j|
        next if input[i][j] == '*'
        count = [i - 1, i, i + 1].filter_map { input[_1] if _1 >= 0 }.sum do |row|
          [j - 1, j, j + 1].filter_map { row[_1] if _1 >= 0 }.count('*')
        end
        res[i][j] = count == 0 ? ' ' : count.to_s
      end
    end
    res
  end
  
end
