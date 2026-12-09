def addMappings($str; $val):
  (. // {}) + ($str / "" | map({(.): $val}) | add);

(addMappings("AEIOULNRST"; 1) |
 addMappings("DG"; 2) |
 addMappings("BCMP"; 3) |
 addMappings("FHVWY"; 4) |
 addMappings("K"; 5) |
 addMappings("JX"; 8) |
 addMappings("QZ"; 10)) as $mappings |
.word | ascii_upcase / "" | map($mappings[.]) | add // 0