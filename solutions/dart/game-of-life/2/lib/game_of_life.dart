class GameOfLife {
  List<List<int>> grid;

  GameOfLife(this.grid);

  void tick() {
    var next = List<List<int>>.generate(
      grid.length, 
      (_) => List<int>.filled(grid[0].length, 0), 
      growable: false,
    );
    for (int i = 0; i < grid.length; ++i) {
      for (int j = 0; j < grid[i].length; ++j) {
        bool onLeft = j == 0;
        bool onRight = j == grid[i].length - 1;
        bool onTop = i == 0;
        bool onBottom = i == grid.length - 1;
        int sum = 0;
        if (!onLeft && !onTop) sum += grid[i - 1][j - 1];
        if (!onLeft) sum += grid[i][j - 1];
        if (!onTop) sum += grid[i - 1][j];
        if (!onRight && !onTop) sum += grid[i - 1][j + 1];
        if (!onRight) sum += grid[i][j + 1];
        if (!onRight && !onBottom) sum += grid[i + 1][j + 1];
        if (!onBottom) sum += grid[i + 1][j];
        if (!onLeft && !onBottom) sum += grid[i + 1][j - 1];
        if (sum == 3 || (grid[i][j] == 1 && sum == 2)) next[i][j] = 1;
      }
    }
    grid = next;
  }

  List<List<int>> matrix() => this.grid;
}
