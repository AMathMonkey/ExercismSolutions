class Raindrops {
  static final MAPPINGS = {
    3: "Pling",
    5: "Plang",
    7: "Plong"
  };

  String convert(int num) {
    final res = MAPPINGS.entries.where((e) => num % e.key == 0).map((e) => e.value).join("");
    return res.isEmpty ? num.toString() : res;
  }
}
