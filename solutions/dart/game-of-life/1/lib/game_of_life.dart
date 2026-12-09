class GameOfLife {
  List<List<int>> input;

  GameOfLife(this.input);

  void tick() {
    List<List<int>> next = [];
    for (int i = 0; i < input.length; ++i) {
      List<int> row = [];
      for (int j = 0; j < input[i].length; ++j) {
        bool onLeft = j == 0;
        bool onRight = j == input[i].length - 1;
        bool onTop = i == 0;
        bool onBottom = i == input.length - 1;
        int sum = 0;
        if (!onLeft && !onTop) sum += input[i - 1][j - 1];
        if (!onLeft) sum += input[i][j - 1];
        if (!onTop) sum += input[i - 1][j];
        if (!onRight && !onTop) sum += input[i - 1][j + 1];
        if (!onRight) sum += input[i][j + 1];
        if (!onRight && !onBottom) sum += input[i + 1][j + 1];
        if (!onBottom) sum += input[i + 1][j];
        if (!onLeft && !onBottom) sum += input[i + 1][j - 1];

        if ((input[i][j] == 1 && sum == 2) || sum == 3) row.add(1);
        else row.add(0);
      }
      next.add(row);
    }
    input = next;
  }

  List<List<int>> matrix() => this.input;
}
