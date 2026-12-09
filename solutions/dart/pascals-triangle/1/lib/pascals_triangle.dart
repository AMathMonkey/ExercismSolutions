class PascalsTriangle {
  List<List<int>> rows(int n) {
    List<List<int>> result = [];
    List<int> prev = [];
    for (int i = 1; i <= n; ++i) {
      prev = row(prev);
      result.add(prev);
    }
    return result;
  }

  List<int> row(List<int> prev) {
    if (prev.isEmpty) return [1];
    List<int> result = [];
    for (int i = 0; i <= prev.length; ++i) {
      if (i == 0) result.add(prev[i]);
      else if (i == prev.length) result.add(prev[i - 1]);
      else result.add(prev[i - 1] + prev[i]);
    }
    return result;
  }
}
