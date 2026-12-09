def addMappings($str; $val):
  reduce ($str / "")[] as $c (.; .[$c] = $val);

({} |
 addMappings("AEIOULNRST"; 1) |
 addMappings("DG"; 2) |
 addMappings("BCMP"; 3) |
 addMappings("FHVWY"; 4) |
 addMappings("K"; 5) |
 addMappings("JX"; 8) |
 addMappings("QZ"; 10)) as $mappings |
reduce (.word | ascii_upcase / "")[] as $c (0; . + $mappings[$c])