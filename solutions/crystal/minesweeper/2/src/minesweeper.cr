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
    [
      i > 0 && j > 0 && @board[i - 1][j - 1] == '*',
      i > 0 && @board[i - 1][j] == '*',
      i > 0 && j + 1 < @cols && @board[i - 1][j + 1] == '*',
      j + 1 < @cols && @board[i][j + 1] == '*',
      i + 1 < @rows && j + 1 < @cols && @board[i + 1][j + 1] == '*',
      i + 1 < @rows && @board[i + 1][j] == '*',
      i + 1 < @rows && j > 0 && @board[i + 1][j - 1] == '*',
      j > 0 && @board[i][j - 1] == '*',
    ].count(true)
  end

end
