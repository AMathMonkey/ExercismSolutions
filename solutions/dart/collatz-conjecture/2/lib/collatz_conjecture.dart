class CollatzConjecture {
  int steps(int n) {
    if (n < 1) throw ArgumentError('Only positive integers are allowed');
    int res = 0;
    while (n > 1) {
      if (n % 2 == 0) n ~/= 2;
      else n = n * 3 + 1;
      ++res;
    }
    return res;
  }
}
