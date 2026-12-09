["black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white"] as $colors |
.colors as $in |
$colors | index($in[0]) * 10 + ($colors | index($in[1]))