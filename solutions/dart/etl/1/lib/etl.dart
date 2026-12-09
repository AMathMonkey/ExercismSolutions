class Etl {
  Map<String, int> transform(Map<String, List<String>> legacy) =>
    Map.fromEntries(legacy.entries.expand((e) {
      int score = int.parse(e.key);
      return e.value.map((letter) => MapEntry(letter.toLowerCase(), score));
    }));
}
