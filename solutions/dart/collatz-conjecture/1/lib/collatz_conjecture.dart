class CollatzConjecture {
  int steps(int n) {
    if (n < 1) throw ArgumentError('Only positive integers are allowed');
    int n1 = n;
    int res = 0;
    while (n1 > 1) {
      if (n1 % 2 == 0) n1 ~/= 2;
      else n1 = n1 * 3 + 1;
      ++res;
    }
    return res;
  }
}
