using System;

public static class CollatzConjecture {
    public static int Steps(int n) {
        if (n < 1) throw new ArgumentOutOfRangeException();
        int result = 0;
        while (n > 1) {
            n = n % 2 == 0 ? n / 2 : n * 3 + 1;
            ++result;
        }
        return result;
    }
}
