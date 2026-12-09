import 'package:collection/collection.dart';

class Hamming {
  int distance(String s1, String s2) {
    if (s1.length != s2.length) throw ArgumentError('strands must be of equal length');
    return IterableZip([s1.runes, s2.runes]).where((l) => l[0] != l[1]).length;
  }
}
