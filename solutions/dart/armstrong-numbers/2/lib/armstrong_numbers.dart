class ArmstrongNumbers {
  bool isArmstrongNumber(String s) {
    final n = BigInt.parse(s);
    return n == s.split('')
      .map(BigInt.parse)
      .map((d) => d.pow(s.length))
      .fold(BigInt.zero, (acc, e) => acc + e);
  }
}
