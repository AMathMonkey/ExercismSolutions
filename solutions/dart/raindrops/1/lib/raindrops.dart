class Raindrops {
  static final MAPPINGS = [
    (3, "Pling"),
    (5, "Plang"),
    (7, "Plong")
  ];

  String convert(int num) {
    final res = MAPPINGS.where((m) => num % m.$1 == 0).map((m) => m.$2).join("");
    return res.isEmpty ? num.toString() : res;
  }
}
