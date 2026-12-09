class ArmstrongNumbers {
  bool isArmstrongNumber(String s) {
    final n = BigInt.parse(s);
    var sum = BigInt.zero;
    for (String d in s.split('')) {
      var bigInt = BigInt.parse(d);
      var prod = BigInt.one;
      for (int i = 0; i < s.length; ++i) prod *= bigInt; 
      sum += prod;
    }
    return sum == n;
  }
}
