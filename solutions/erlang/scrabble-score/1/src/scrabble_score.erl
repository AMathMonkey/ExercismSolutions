-module(scrabble_score).

-export([score/1]).

value($a) -> 1;
value($e) -> 1;
value($i) -> 1;
value($o) -> 1;
value($u) -> 1;
value($l) -> 1;
value($n) -> 1;
value($r) -> 1;
value($s) -> 1;
value($t) -> 1;
value($d) -> 2;
value($g) -> 2;
value($b) -> 3;
value($c) -> 3;
value($m) -> 3;
value($p) -> 3;
value($f) -> 4;
value($h) -> 4;
value($v) -> 4;
value($w) -> 4;
value($y) -> 4;
value($k) -> 5;
value($j) -> 8;
value($x) -> 8;
value($q) -> 10;
value($z) -> 10.

score(Word) -> score(string:lowercase(Word), 0).

score("", Acc) -> Acc;
score([C | Rest], Acc) -> score(Rest, value(C) + Acc).
