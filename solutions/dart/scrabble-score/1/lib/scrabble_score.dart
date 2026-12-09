final MAPPINGS = _getMappings();

Map<int, int> _getMappings() {
  final result = Map<int, int>();
  for (final c in "AEIOULNRST".runes) result[c] = 1;
  for (final c in "DG".runes) result[c] = 2;
  for (final c in "BCMP".runes) result[c] = 3;
  for (final c in "FHVWY".runes) result[c] = 4;
  for (final c in "K".runes) result[c] = 5;
  for (final c in "JX".runes) result[c] = 8;
  for (final c in "QZ".runes) result[c] = 10;
  return result;
}

int score(String word) => word.toUpperCase()
  .runes.map((c) => MAPPINGS[c] ?? 0)
  .fold(0, (acc, s) => acc + s);
