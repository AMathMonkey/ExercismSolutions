class InvalidNucleotideException {
  final String invalidNucleotide;
  InvalidNucleotideException(this.invalidNucleotide) {}
}

class NucleotideCount {
  Map<String, int> count(final String strand) {
    final acc = {"A": 0, "C": 0, "G": 0, "T": 0};
    for (String c in strand.split('')) {
      acc.update(c, (v) => v + 1, ifAbsent: () => throw InvalidNucleotideException(c));
    }
    return acc;
  }
}
