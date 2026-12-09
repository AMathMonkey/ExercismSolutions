class Brackets

  MAPPINGS = { ']' => '[', ')' => '(', '}' => '{' }
  
  def self.paired?(str)
    stack = []
    str.each_char do |c|
      case c
        when *MAPPINGS.values then stack.push(c)
        when *MAPPINGS.keys then return false unless stack.pop == MAPPINGS[c]
      end
    end
    stack.empty?
  end
  
end