import 'package:collection/collection.dart';

class Proverb {
  String recite(List<String> pieces) {
    final lines = IterableZip([pieces, pieces.skip(1)])
      .map((l) => "For want of a ${l[0]} the ${l[1]} was lost.")
      .toList();
    if (pieces.isNotEmpty) lines.add("And all for the want of a ${pieces[0]}.");
    return lines.join("\n");
  }
}
