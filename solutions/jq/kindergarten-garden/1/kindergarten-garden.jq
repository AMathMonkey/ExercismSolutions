def letter_to_number: explode[0] - ("A" | explode[0]);

{C: "clover", G: "grass", R: "radishes", V: "violets"} as $MAPPINGS |
(.student[0:1] | letter_to_number) * 2 as $index |

.diagram | split("\n") | map(split("")) |
map(.[$index : $index + 2]) | add | map($MAPPINGS[.])
