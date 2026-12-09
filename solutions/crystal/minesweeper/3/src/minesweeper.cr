class Minesweeper

  @board : Array(Array(Char))

  def initialize(board : Array(String))
    @board = board.map(&.chars)
    @rows = board.size
    @cols = @rows > 0 ? board[0].size : 0
  end

  def annotate
    result = @board.map(&.clone)
    @rows.times do |i|
      @cols.times do |j|
        next if @board[i][j] == '*'
        mines = count_mines(i, j)
        result[i][j] = mines.to_s[0] if mines > 0
      end
    end
    result.map(&.join)
  end

  def count_mines(i, j)
    [-1, 0, 1].each_cartesian([-1, 0, 1]).sum do |x, y|
      i1 = i + x
      j1 = j + y
      (i1 >= 0 && i1 < @rows && j1 >= 0 && j1 < @cols && @board[i1][j1] == '*') ? 1 : 0
    end
  end

end
