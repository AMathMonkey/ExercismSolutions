def toRna:
  {G: "C", C: "G", T: "A", A: "U"} as $mappings |
  . / "" | map($mappings[.]) | join("");
